From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serd: 0.28.0 -> 0.30.0
Date: Wed, 08 Aug 2018 08:40:17 +0000
Message-ID: <44687.c411332016@nixpkgs.nixlore.dev>
In-Reply-To: <44687@nixpkgs.nixlore.dev>
References: <44687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44687#issuecomment-411332016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44687&attempt_id=90050590-93ac-45f6-acb9-486b2343dcec)

Attempted: serd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0
shrinking /nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0/bin/serdi
shrinking /nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0/lib/libserd-0.so.0.30.0
gzipping man pages under /nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0/lib  /nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0/bin
patching script interpreter paths in /nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0
checking for references to /build in /nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0...
/nix/store/27g41a39l8rkif2g64qkiv5068na7n9d-serd-0.30.0
```
