From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] chromium: build with gcc7
Date: Wed, 11 Apr 2018 22:04:17 +0000
Message-ID: <38799.c380610456@nixpkgs.nixlore.dev>
In-Reply-To: <38799@nixpkgs.nixlore.dev>
References: <38799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38799#issuecomment-380610456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38799&attempt_id=54701a7c-b4ff-468c-b0fa-c3c4c7f71a72)

Attempted: chromium

Partial log (click to expand)
```
make[2]: Leaving directory '/build/adwaita-icon-theme-3.24.0'
make[1]: Leaving directory '/build/adwaita-icon-theme-3.24.0'
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wgh3g1pcn2rx90i3zy98rjn2va9mp27g-adwaita-icon-theme-3.24.0
patching script interpreter paths in /nix/store/wgh3g1pcn2rx90i3zy98rjn2va9mp27g-adwaita-icon-theme-3.24.0
checking for references to /build in /nix/store/wgh3g1pcn2rx90i3zy98rjn2va9mp27g-adwaita-icon-theme-3.24.0...
cannot build derivation '/nix/store/gwq8k3na129ifqhspgay1yrzriv6xjl4-chromium-65.0.3325.162.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gwq8k3na129ifqhspgay1yrzriv6xjl4-chromium-65.0.3325.162.drv' failed
```
