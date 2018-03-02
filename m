From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtester: fix cross build
Date: Fri, 02 Mar 2018 11:18:59 +0000
Message-ID: <36207.c369895305@nixpkgs.nixlore.dev>
In-Reply-To: <36207@nixpkgs.nixlore.dev>
References: <36207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36207#issuecomment-369895305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36207&attempt_id=d12b57fa-b55c-4640-b735-61a2dbaa1cb5)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0/man to /nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0
shrinking /nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0/bin/memtester
gzipping man pages under /nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0/bin 
patching script interpreter paths in /nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0
checking for references to /tmp/nix-build-memtester-4.3.0.drv-0 in /nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0...
/nix/store/65c55863x0ax8m471zn023vwdzgn0ys0-memtester-4.3.0
```
