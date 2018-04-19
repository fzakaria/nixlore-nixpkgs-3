From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable some imake builds on darwin
Date: Thu, 19 Apr 2018 20:46:35 +0000
Message-ID: <39173.c382875450@nixpkgs.nixlore.dev>
In-Reply-To: <39173@nixpkgs.nixlore.dev>
References: <39173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39173#issuecomment-382875450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39173&attempt_id=32f96e7c-6dd5-4cbe-a283-bbddfdb7f979)

Attempted: xskat

Partial log (click to expand)
```
+ mkdir -p /nix/store/8nkcz6ng7b6rgckl0jfd6darnm3nmrv1-xskat-4.0/man/man1
install -c -m 0444 xskat._man /nix/store/8nkcz6ng7b6rgckl0jfd6darnm3nmrv1-xskat-4.0/man/man1/xskat.1
install -c -m 0444 xskat-de._man /nix/store/8nkcz6ng7b6rgckl0jfd6darnm3nmrv1-xskat-4.0/man/man1/xskat-de.1
install.man in . done
post-installation fixup
moving /nix/store/8nkcz6ng7b6rgckl0jfd6darnm3nmrv1-xskat-4.0/man to /nix/store/8nkcz6ng7b6rgckl0jfd6darnm3nmrv1-xskat-4.0/share/man
gzipping man pages under /nix/store/8nkcz6ng7b6rgckl0jfd6darnm3nmrv1-xskat-4.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8nkcz6ng7b6rgckl0jfd6darnm3nmrv1-xskat-4.0/bin
patching script interpreter paths in /nix/store/8nkcz6ng7b6rgckl0jfd6darnm3nmrv1-xskat-4.0
```
