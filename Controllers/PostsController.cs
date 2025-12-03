using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using BloggingPlatformAPI.Data;
using BloggingPlatformAPI.DTOs;
using BloggingPlatformAPI.Models;

namespace BloggingPlatformAPI.Controllers;

[ApiController]
[Route("posts")]
public class PostsController : ControllerBase
{
    private readonly ApplicationDbContext _context;

    public PostsController(ApplicationDbContext context)
    {
        _context = context;
    }

    // GET: /posts?term=search
    [HttpGet]
    public async Task<ActionResult<IEnumerable<BlogPostResponseDto>>> GetAllPosts([FromQuery] string? term)
    {
        IQueryable<BlogPost> query = _context.BlogPosts;

        if (!string.IsNullOrWhiteSpace(term))
        {
            var searchTerm = term.ToLower();
            query = query.Where(p => 
                p.Title.ToLower().Contains(searchTerm) ||
                p.Content.ToLower().Contains(searchTerm) ||
                p.Category.ToLower().Contains(searchTerm)
            );
        }

        var posts = await query.OrderByDescending(p => p.CreatedAt).ToListAsync();
        
        var response = posts.Select(p => new BlogPostResponseDto
        {
            Id = p.Id,
            Title = p.Title,
            Content = p.Content,
            Category = p.Category,
            Tags = p.Tags,
            CreatedAt = p.CreatedAt,
            UpdatedAt = p.UpdatedAt
        }).ToList();

        return Ok(response);
    }

    // GET: /posts/1
    [HttpGet("{id}")]
    public async Task<ActionResult<BlogPostResponseDto>> GetPost(int id)
    {
        var post = await _context.BlogPosts.FindAsync(id);

        if (post == null)
        {
            return NotFound(new { message = $"Blog post with ID {id} not found" });
        }

        var response = new BlogPostResponseDto
        {
            Id = post.Id,
            Title = post.Title,
            Content = post.Content,
            Category = post.Category,
            Tags = post.Tags,
            CreatedAt = post.CreatedAt,
            UpdatedAt = post.UpdatedAt
        };

        return Ok(response);
    }

    // POST: /posts
    [HttpPost]
    public async Task<ActionResult<BlogPostResponseDto>> CreatePost(CreateBlogPostDto createDto)
    {
        if (!ModelState.IsValid)
        {
            return BadRequest(ModelState);
        }

        var now = DateTime.UtcNow;
        var post = new BlogPost
        {
            Title = createDto.Title,
            Content = createDto.Content,
            Category = createDto.Category,
            Tags = createDto.Tags ?? new List<string>(),
            CreatedAt = now,
            UpdatedAt = now
        };

        _context.BlogPosts.Add(post);
        await _context.SaveChangesAsync();

        var response = new BlogPostResponseDto
        {
            Id = post.Id,
            Title = post.Title,
            Content = post.Content,
            Category = post.Category,
            Tags = post.Tags,
            CreatedAt = post.CreatedAt,
            UpdatedAt = post.UpdatedAt
        };

        return CreatedAtAction(nameof(GetPost), new { id = post.Id }, response);
    }

    // PUT: /posts/1
    [HttpPut("{id}")]
    public async Task<ActionResult<BlogPostResponseDto>> UpdatePost(int id, UpdateBlogPostDto updateDto)
    {
        if (!ModelState.IsValid)
        {
            return BadRequest(ModelState);
        }

        var post = await _context.BlogPosts.FindAsync(id);

        if (post == null)
        {
            return NotFound(new { message = $"Blog post with ID {id} not found" });
        }

        post.Title = updateDto.Title;
        post.Content = updateDto.Content;
        post.Category = updateDto.Category;
        post.Tags = updateDto.Tags ?? new List<string>();
        post.UpdatedAt = DateTime.UtcNow;

        try
        {
            await _context.SaveChangesAsync();
        }
        catch (DbUpdateConcurrencyException)
        {
            if (!await BlogPostExists(id))
            {
                return NotFound(new { message = $"Blog post with ID {id} not found" });
            }
            throw;
        }

        var response = new BlogPostResponseDto
        {
            Id = post.Id,
            Title = post.Title,
            Content = post.Content,
            Category = post.Category,
            Tags = post.Tags,
            CreatedAt = post.CreatedAt,
            UpdatedAt = post.UpdatedAt
        };

        return Ok(response);
    }

    // DELETE: /posts/1
    [HttpDelete("{id}")]
    public async Task<IActionResult> DeletePost(int id)
    {
        var post = await _context.BlogPosts.FindAsync(id);

        if (post == null)
        {
            return NotFound(new { message = $"Blog post with ID {id} not found" });
        }

        _context.BlogPosts.Remove(post);
        await _context.SaveChangesAsync();

        return NoContent();
    }

    private async Task<bool> BlogPostExists(int id)
    {
        return await _context.BlogPosts.AnyAsync(e => e.Id == id);
    }
}
