From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.54 -> 9.55
Date: Tue, 20 Mar 2018 12:42:59 +0000
Message-ID: <37441.c374583578@nixpkgs.nixlore.dev>
In-Reply-To: <37441@nixpkgs.nixlore.dev>
References: <37441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37441#issuecomment-374583578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37441&attempt_id=5afcab6a-415c-4ee8-9d48-40c4ab58e40b)

Attempted: hdparm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55
shrinking /nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55/sbin/hdparm
gzipping man pages under /nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55/sbin
patching script interpreter paths in /nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55
checking for references to /build in /nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55...
moving /nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55/sbin/* to /nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55/bin
/nix/store/9abla9hl91wvxvcbrif9xjhsb164lgxc-hdparm-9.55
```
