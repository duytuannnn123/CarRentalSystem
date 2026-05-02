using Microsoft.AspNetCore.Mvc;

namespace CarRentalSystem.Controllers
{
    public class HomeController : Controller
    {
        public IActionResult Index() => View();
        public IActionResult About() => View();
        public IActionResult Services() => View();
        public IActionResult Pricing() => View();
        public IActionResult Cars() => View();
        public IActionResult Contact() => View();
        public IActionResult Blog() => View();
        public IActionResult CarSingle() => View();
        public IActionResult Checkout() => View();
    }
}