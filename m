From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 2.1.1 -> 4.0.0
Date: Mon, 26 Feb 2018 09:44:54 +0000
Message-ID: <35645.c368444132@nixpkgs.nixlore.dev>
In-Reply-To: <35645@nixpkgs.nixlore.dev>
References: <35645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35645#issuecomment-368444132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35645&attempt_id=6ed50bd2-ae7f-41ba-9564-39544e196ccc)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nhws0pvzm281bnal7006diwafmyvh23h-flacon-4.0.0
shrinking /nix/store/nhws0pvzm281bnal7006diwafmyvh23h-flacon-4.0.0/bin/.flacon-wrapped
gzipping man pages under /nix/store/nhws0pvzm281bnal7006diwafmyvh23h-flacon-4.0.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhws0pvzm281bnal7006diwafmyvh23h-flacon-4.0.0/bin 
patching script interpreter paths in /nix/store/nhws0pvzm281bnal7006diwafmyvh23h-flacon-4.0.0
checking for references to /tmp/nix-build-flacon-4.0.0.drv-0 in /nix/store/nhws0pvzm281bnal7006diwafmyvh23h-flacon-4.0.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/nhws0pvzm281bnal7006diwafmyvh23h-flacon-4.0.0
```
