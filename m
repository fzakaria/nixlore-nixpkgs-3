From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 11.1 -> 11.2
Date: Wed, 21 Feb 2018 13:52:50 +0000
Message-ID: <35272.c367332220@nixpkgs.nixlore.dev>
In-Reply-To: <35272@nixpkgs.nixlore.dev>
References: <35272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35272#issuecomment-367332220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35272&attempt_id=1060fcf0-47e4-455b-8ed7-79e43c147ed1)

Partial log (click to expand)
```
  /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c snapraid '/nix/store/hd9ybpkc0wqivr4pbmn5d5xb8jmsf2yv-snapraid-11.2/bin'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/mkdir -p '/nix/store/hd9ybpkc0wqivr4pbmn5d5xb8jmsf2yv-snapraid-11.2/share/man/man1'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c -m 644 snapraid.1 '/nix/store/hd9ybpkc0wqivr4pbmn5d5xb8jmsf2yv-snapraid-11.2/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-snapraid-11.2.drv-0/snapraid'
post-installation fixup
gzipping man pages under /nix/store/hd9ybpkc0wqivr4pbmn5d5xb8jmsf2yv-snapraid-11.2/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hd9ybpkc0wqivr4pbmn5d5xb8jmsf2yv-snapraid-11.2/bin
patching script interpreter paths in /nix/store/hd9ybpkc0wqivr4pbmn5d5xb8jmsf2yv-snapraid-11.2
/nix/store/hd9ybpkc0wqivr4pbmn5d5xb8jmsf2yv-snapraid-11.2
```
