From: "luzpaz" <luzpaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update SweetHome3D to 6.2
Date: Mon, 25 Feb 2019 10:49:00 +0000
Message-ID: <54549.c466965523@nixpkgs.nixlore.dev>
In-Reply-To: <54549@nixpkgs.nixlore.dev>
References: <54549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54549#issuecomment-466965523
X-GitHub-Login: luzpaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1.2 was released
```
Version 6.1.2, February 1, 2019
Fixed a regression that prevented from changing the dash style of polylines.
Fixed double actions provoked by shortcuts on some non Latin keyboards under macOS.
Fixed shortcuts for zooming and changing text size under macOS.
Other minor bugs fixes.

Version 6.1, January 22, 2019
Managed the selection toggling of an item in the furniture list without losing the selection of other items in the plan.
Optimized the cache management of the furniture top views in the plan for similar furniture.
Fixed the location of the top view of a piece of furniture in its selection rectangle at large zoom factors.
Used more precise text widths to correctly align multi line texts.
Fixed how the application is displayed in languages oriented from right to left.
Fixed wrong parsing of some math expressions when the selected length unit is not cm.
Fixed 3D offscreen rendering under Windows when setting Z-buffer depth size is not supported.
Removed wall parts under openings higher than the top of a trapezoidal wall.
Added support for mirrors on hinge and rail with the sweethome3d_window_mirror_on_hinge_ / sweethome3d_window_mirror_on_rail_ new shape prefixes.
Accepted spaces in the texture image path of map_Kd items in MTL files.
Added information about the memory used by the program in About dialog box.
Improved the user interface of the Furniture Library Editor and Textures Library Editor when used with HiDPI screens under Windows and Linux.
Added a macOS application bundled with Oracle Java 8 in the portable version.
Replaced JRE 8u181 by JRE 8u202 in Sweet Home 3D installers bundled with Java.
```
