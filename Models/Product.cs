using System.ComponentModel.DataAnnotations;

namespace wt_lab12_12auth_validation_makarevich.Models;

public class Product
{
    public int Id { get; set; }
    
    [Required]
    public string Name { get; set; } = "";

    public string Category { get; set; } = "";
    
    public decimal Price { get; set; }
    
    public bool IsAvailable { get; set; }
    
    public string Description { get; set; } = "";
}