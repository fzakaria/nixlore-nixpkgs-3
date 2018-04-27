From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create NixOS module for spice-gtk usb redirection
Date: Fri, 27 Apr 2018 17:46:14 +0000
Message-ID: <39618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39618
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

To use the usb redirection features of `virt-manager` or`virt-viewer` in NixOS, the user currently has to put `spice-gtk` into `environment.SystemPackages`, create a setuid wrapper, and activate a `polkit` action. This is neither obvious nor user-friendly, and currently undocumented except for some code comments.

Creating a little NixOS module to hide these steps behind a single config option will make this much easier to use. 

I plan to implement this for 18.09 but anyone feel free to do it earlier...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39618
