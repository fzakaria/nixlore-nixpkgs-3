From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: support opening urls under wayland
Date: Tue, 25 Sep 2018 19:33:37 +0000
Message-ID: <47351.c424472575@nixpkgs.nixlore.dev>
In-Reply-To: <47351@nixpkgs.nixlore.dev>
References: <47351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47351#issuecomment-424472575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47351&attempt_id=1990ee13-2726-435e-821f-3e5c078001a0)

Attempted: tdesktop

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/grbjac6k3d4avyr4a8sla1hf3h83ma28-telegram-desktop-1.3.14
shrinking /nix/store/grbjac6k3d4avyr4a8sla1hf3h83ma28-telegram-desktop-1.3.14/bin/telegram-desktop
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/grbjac6k3d4avyr4a8sla1hf3h83ma28-telegram-desktop-1.3.14/bin
patching script interpreter paths in /nix/store/grbjac6k3d4avyr4a8sla1hf3h83ma28-telegram-desktop-1.3.14
checking for references to /build in /nix/store/grbjac6k3d4avyr4a8sla1hf3h83ma28-telegram-desktop-1.3.14...
postPatchMkspecs
postPatchMkspecs
/nix/store/grbjac6k3d4avyr4a8sla1hf3h83ma28-telegram-desktop-1.3.14
```
