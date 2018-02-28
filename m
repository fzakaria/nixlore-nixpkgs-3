From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttylog: 0.29 -> 0.31
Date: Wed, 28 Feb 2018 04:59:04 +0000
Message-ID: <36069.c369122018@nixpkgs.nixlore.dev>
In-Reply-To: <36069@nixpkgs.nixlore.dev>
References: <36069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36069#issuecomment-369122018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36069&attempt_id=50cf17a3-ab51-4acd-915d-88be2409d9b6)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31
shrinking /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/sbin/ttylog
gzipping man pages under /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/sbin 
patching script interpreter paths in /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31
checking for references to /tmp/nix-build-ttylog-0.31.drv-0 in /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31...
moving /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/sbin/* to /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin
/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31
```
