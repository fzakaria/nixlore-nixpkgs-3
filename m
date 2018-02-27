From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.34 -> 6.35
Date: Tue, 27 Feb 2018 03:36:21 +0000
Message-ID: <35722.c368736518@nixpkgs.nixlore.dev>
In-Reply-To: <35722@nixpkgs.nixlore.dev>
References: <35722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35722#issuecomment-368736518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35722&attempt_id=563da2d7-90d2-4178-a5b5-a570a6a3b55e)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35
shrinking /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35/sbin/ipset
shrinking /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35/lib/libipset.so.11.0.0
gzipping man pages under /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35/lib  /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35/sbin 
patching script interpreter paths in /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35
checking for references to /tmp/nix-build-ipset-6.35.drv-0 in /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35...
moving /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35/sbin/* to /nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35/bin
/nix/store/paz6j5dhl2i8wd8r1hvf2i9w594fl52x-ipset-6.35
```
