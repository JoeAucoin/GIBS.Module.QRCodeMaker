# GIBS.Module.QRCodeMaker

# Oqtane QR Code Maker

Effortlessly create, customize, and manage dynamic QR codes directly within your Oqtane website. Bridge the gap between your physical and digital marketing with a single, powerful tool.

---

## 🚀 Features

### Versatile QR Code Types
Generate codes for any need:  
- vCards (Virtual Business Card)  
- WiFi access  
- Calendar events  
- Google reviews  
- Email  
- URLs  
- Plain text  
One module covers all your marketing and operational needs.

### Full Color Customization
Match your brand identity perfectly.  
Use intuitive color pickers to select custom colors for both the QR code and its background, ensuring seamless integration with your designs.

### Instant Save & Management
A streamlined workflow saves every generated QR code automatically.  
The integrated management portal lets you view, edit, and delete your saved codes with ease.

### Instant Preview & Download
See your QR code as you create it with a live preview.  
Once you're happy, download the high-quality PNG image with a single click, ready for print or digital use.

### Organize with Names & Notes
Never lose track of your campaigns.  
Assign a friendly name and add detailed notes to every QR code you create, making it easy to manage your assets as your library grows.

### Secure & Integrated
Built for the Oqtane framework, our module respects all security roles and permissions.  
Manage access using Oqtane's built-in security model for complete peace of mind.

---

## 🛠 How It Works

**1. Select & Customize**  
Choose a QR code type from the extensive list and customize the colors to match your brand.

**2. Enter Your Data**  
Fill in the dynamic form with your content—a URL, contact details, event information, and more.

**3. Generate & Deploy**  
Click to generate and save your code instantly. Download the image and use it anywhere!

---

## 🔄 .NET 11 Upgrade Notes

This module targets **.NET 11** and Oqtane **11.0.0**.

- Install the .NET 11 SDK on development and build environments.
- Framework references use existing Debug assemblies under the sibling `oqtane.framework` directory; framework projects are excluded from solution builds.
- Build with `dotnet build Package\GIBS.Module.QRCodeMaker.Package.csproj -c Release`. The package is created in `Package`, and old packages for this module are deleted before packaging.
- Module deployment copies are enabled by default (`DeployToOqtane=true`): Debug builds copy module assemblies and assets to the host, and Release builds copy the package to the host's `Packages` directory. Framework source files are not edited.
- Build the Package project in Debug before starting the site so Oqtane can discover the module. Use `-p:DeployToOqtane=false` for a local-only build without framework writes.
- QRCoder 1.6.0 is retained for QR generation and included in the release package and both Debug deployment scripts.
- Release packaging includes .NET 11 `PackageAssets.json` and static-web-asset targets, while preserving the existing `wwwroot\Modules` layout.

---

## 📦 Installation

1. Download the module from the [Oqtane Marketplace](#) or [GitHub Releases](#).
2. Install it into your Oqtane site using the standard module installation process.
3. Add the QR Code Maker module to any page and start creating!

---

## 💡 Use Cases

- Business cards with QR codes for instant contact sharing
- WiFi access codes for guests
- Event invitations with calendar integration
- Google review requests for local businesses
- Marketing campaigns with trackable URLs
- Secure email links and more!

---

## 📝 License

&copy; 2025 GIBS.Module.QRCodeMaker. All Rights Reserved.

---

Ready to connect your worlds?  
**[Get the QR Code Maker Module today!](#)**
