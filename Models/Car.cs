using System.ComponentModel.DataAnnotations;

namespace CarRentalSystem.Models
{
    public class Car
    {
        [Key]
        public int Id { get; set; }

        [Required]
        public string Name { get; set; }

        public string? Brand { get; set; }

        [Required]
        public decimal PricePerDay { get; set; }

        public string? ImageUrl { get; set; }

        public int Seats { get; set; } = 5;

        public string? Transmission { get; set; } // Tự động / Số sàn

        public string? Fuel { get; set; } // Xăng / Dầu

        public bool IsAvailable { get; set; } = true;
    }
}