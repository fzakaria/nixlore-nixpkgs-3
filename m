From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diction: 1.11 -> 1.13
Date: Fri, 30 Mar 2018 04:00:28 +0000
Message-ID: <38099.c377439424@nixpkgs.nixlore.dev>
In-Reply-To: <38099@nixpkgs.nixlore.dev>
References: <38099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38099#issuecomment-377439424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38099&attempt_id=de79167b-9f31-4416-a454-851a85d0d64d)

Attempted: diction

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7583849c1dwqg9ryxy8ws0y8sagnxm1s-diction-1.13
shrinking /nix/store/7583849c1dwqg9ryxy8ws0y8sagnxm1s-diction-1.13/bin/style
shrinking /nix/store/7583849c1dwqg9ryxy8ws0y8sagnxm1s-diction-1.13/bin/diction
gzipping man pages under /nix/store/7583849c1dwqg9ryxy8ws0y8sagnxm1s-diction-1.13/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7583849c1dwqg9ryxy8ws0y8sagnxm1s-diction-1.13/bin
patching script interpreter paths in /nix/store/7583849c1dwqg9ryxy8ws0y8sagnxm1s-diction-1.13
checking for references to /build in /nix/store/7583849c1dwqg9ryxy8ws0y8sagnxm1s-diction-1.13...
/nix/store/7583849c1dwqg9ryxy8ws0y8sagnxm1s-diction-1.13
```
