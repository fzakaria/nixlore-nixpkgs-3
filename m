From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: 1.19 -> 1.20
Date: Tue, 27 Feb 2018 16:12:45 +0000
Message-ID: <35879.c368932324@nixpkgs.nixlore.dev>
In-Reply-To: <35879@nixpkgs.nixlore.dev>
References: <35879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35879#issuecomment-368932324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35879&attempt_id=a0b4cfa0-9ef2-4ef9-9a7d-2d0682b295b9)

Partial log (click to expand)
```
install -m 644 ./doc/lzip.1 "/nix/store/y8gzi68gamcb4wjrhm075vg5xv3gjfam-lzip-1.20/share/man/man1/lzip.1"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y8gzi68gamcb4wjrhm075vg5xv3gjfam-lzip-1.20
shrinking /nix/store/y8gzi68gamcb4wjrhm075vg5xv3gjfam-lzip-1.20/bin/lzip
gzipping man pages under /nix/store/y8gzi68gamcb4wjrhm075vg5xv3gjfam-lzip-1.20/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8gzi68gamcb4wjrhm075vg5xv3gjfam-lzip-1.20/bin 
patching script interpreter paths in /nix/store/y8gzi68gamcb4wjrhm075vg5xv3gjfam-lzip-1.20
checking for references to /tmp/nix-build-lzip-1.20.drv-0 in /nix/store/y8gzi68gamcb4wjrhm075vg5xv3gjfam-lzip-1.20...
/nix/store/y8gzi68gamcb4wjrhm075vg5xv3gjfam-lzip-1.20
```
