From: "saboteurspk" <saboteurspk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Phosh - Mobile-friendly replacement for the GNOME shell
Date: Sun, 03 Nov 2019 14:37:57 +0000
Message-ID: <72715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72715
X-GitHub-Login: saboteurspk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The Phone’s shell Phosh is based on GNOME technologies (GTK, GSettings, DBus) and uses a custom Wayland compositor.

**Metadata**

* homepage URL: https://developer.puri.sm/Librem5/Software_Reference/Environments/Phosh.html
* source URL: https://source.puri.sm/Librem5/phosh
* license: gpl3
* platforms: linux

As NixOS will be supported on new linux friendly phone called [PinePhone](https://www.pine64.org/pinephone) this package could provide highly usable mobile UI.
Packaging of this should be quite easy (postmarketOS build definitions, that show dependencies and build systems used, are available). Main problems are some rust dependencies in squeekboard (virtual keyboard for Phosh) which is dependency for this package.

Build definitions that could help:
[Phosh - main package](https://gitlab.com/postmarketOS/pmaports/blob/master/phosh/phosh/APKBUILD)
[Phoc - dependency package - custom wayland compositor](https://gitlab.com/postmarketOS/pmaports/blob/master/phosh/phoc/APKBUILD)
[Squeekboard - dependency package - custom virtual keyboard ](https://gitlab.com/postmarketOS/pmaports/blob/master/phosh/squeekboard/APKBUILD)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72715
