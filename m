From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convmv: 1.15 -> 2.04
Date: Mon, 26 Feb 2018 02:11:45 +0000
Message-ID: <35600.c368370463@nixpkgs.nixlore.dev>
In-Reply-To: <35600@nixpkgs.nixlore.dev>
References: <35600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35600#issuecomment-368370463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35600&attempt_id=906969f2-53b4-4aba-9c23-d1f5cea5079e)

Partial log (click to expand)
```
cp convmv.1.gz /nix/store/sfw526iv7av4agb4s2kbpy6882vk8h8x-convmv-2.04/share/man/man1/
install -m 755 convmv /nix/store/sfw526iv7av4agb4s2kbpy6882vk8h8x-convmv-2.04/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sfw526iv7av4agb4s2kbpy6882vk8h8x-convmv-2.04
gzipping man pages under /nix/store/sfw526iv7av4agb4s2kbpy6882vk8h8x-convmv-2.04/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sfw526iv7av4agb4s2kbpy6882vk8h8x-convmv-2.04/bin 
patching script interpreter paths in /nix/store/sfw526iv7av4agb4s2kbpy6882vk8h8x-convmv-2.04
checking for references to /tmp/nix-build-convmv-2.04.drv-0 in /nix/store/sfw526iv7av4agb4s2kbpy6882vk8h8x-convmv-2.04...
/nix/store/sfw526iv7av4agb4s2kbpy6882vk8h8x-convmv-2.04
```
