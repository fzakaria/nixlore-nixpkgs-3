From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpipeline: 1.4.1 -> 1.5.0
Date: Tue, 27 Feb 2018 06:02:55 +0000
Message-ID: <35795.c368757622@nixpkgs.nixlore.dev>
In-Reply-To: <35795@nixpkgs.nixlore.dev>
References: <35795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35795#issuecomment-368757622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35795&attempt_id=b6b28168-3939-43dd-8b80-05ca6c32983a)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libpipeline-1.5.0.drv-0/libpipeline-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0
shrinking /nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0/lib/libpipeline.so.1.5.0
gzipping man pages under /nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0/lib 
patching script interpreter paths in /nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0
checking for references to /tmp/nix-build-libpipeline-1.5.0.drv-0 in /nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0...
/nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0
```
