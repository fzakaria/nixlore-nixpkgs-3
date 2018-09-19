From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: ensure run-directory is /run/lightdm
Date: Wed, 19 Sep 2018 19:19:25 +0000
Message-ID: <46907.c422926445@nixpkgs.nixlore.dev>
In-Reply-To: <46907@nixpkgs.nixlore.dev>
References: <46907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46907#issuecomment-422926445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46907&attempt_id=3558d7c5-40da-497d-bfb4-5f572cc7ae86)

Attempted: lightdm

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0/lib  /nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0/libexec  /nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0/bin  /nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0/sbin
patching script interpreter paths in /nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0
checking for references to /build in /nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0...
moving /nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0/sbin/* to /nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/x806qw6lq93maiay0px972nlf183gw71-lightdm-1.28.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x806qw6lq93maiay0px972nlf183gw71-lightdm-1.28.0-dev/lib
patching script interpreter paths in /nix/store/x806qw6lq93maiay0px972nlf183gw71-lightdm-1.28.0-dev
checking for references to /build in /nix/store/x806qw6lq93maiay0px972nlf183gw71-lightdm-1.28.0-dev...
/nix/store/4ryyfh7yna983hkpwnwxr3lwjxy2d2f8-lightdm-1.28.0
```
