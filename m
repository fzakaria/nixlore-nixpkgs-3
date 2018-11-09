From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irqbalance: 1.4.0 -> 1.5.0
Date: Fri, 09 Nov 2018 22:50:09 +0000
Message-ID: <50081.c437519880@nixpkgs.nixlore.dev>
In-Reply-To: <50081@nixpkgs.nixlore.dev>
References: <50081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50081#issuecomment-437519880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50081&attempt_id=f6d1672f-34d4-4efd-961d-39950b7a9389)

Attempted: irqbalance

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0
shrinking /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0/sbin/irqbalance-ui
shrinking /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0/sbin/irqbalance
gzipping man pages under /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0/sbin
patching script interpreter paths in /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0
checking for references to /build in /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0...
moving /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0/sbin/* to /nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0/bin
/nix/store/nibmppf4f5jfzbdlaacfhwwmpzsi1n35-irqbalance-1.5.0
```
