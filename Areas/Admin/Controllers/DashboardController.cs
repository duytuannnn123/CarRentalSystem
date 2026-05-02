using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using CarRentalSystem.Data;

namespace CarRentalSystem.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class DashboardController : Controller
    {
        private readonly ApplicationDbContext _context;

        public DashboardController(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<IActionResult> Index()
{
    ViewBag.TotalCars = await _context.Cars.CountAsync();
    ViewBag.TotalBookings = await _context.Bookings.CountAsync();
    
    // Đếm đơn hàng có Status = 0 (Chờ duyệt)
    ViewBag.NewBookings = await _context.Bookings.CountAsync(b => b.Status == 0);

    return View();
}
    }
}