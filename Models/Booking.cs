using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace CarRentalSystem.Models
{
    public class Booking
    {
        [Key]
        public int Id { get; set; }

        public string CustomerName { get; set; }

        public string PhoneNumber { get; set; }

        public string? PickupLocation { get; set; }

        public DateTime PickupDate { get; set; }

        public DateTime ReturnDate { get; set; }

        public string? Message { get; set; }

        public int Status { get; set; } = 0; // Trong ảnh của bạn Status là int(11)

        public DateTime CreatedAt { get; set; } = DateTime.Now;

        public int CarId { get; set; }
        
        [ForeignKey("CarId")]
        public virtual Car? Car { get; set; }
    }
}