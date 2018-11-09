From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblognorm: 2.0.5 -> 2.0.6
Date: Fri, 09 Nov 2018 20:25:47 +0000
Message-ID: <50063.c437484848@nixpkgs.nixlore.dev>
In-Reply-To: <50063@nixpkgs.nixlore.dev>
References: <50063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50063#issuecomment-437484848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50063&attempt_id=e1cce7b9-8a95-4b0c-8856-4ca974e58482)

Attempted: liblognorm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/liblognorm-2.0.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0sy10rzrr8jzjlhzw9yc9zck8k0y5z8g-liblognorm-2.0.6
shrinking /nix/store/0sy10rzrr8jzjlhzw9yc9zck8k0y5z8g-liblognorm-2.0.6/bin/lognormalizer
shrinking /nix/store/0sy10rzrr8jzjlhzw9yc9zck8k0y5z8g-liblognorm-2.0.6/lib/liblognorm.so.5.1.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sy10rzrr8jzjlhzw9yc9zck8k0y5z8g-liblognorm-2.0.6/lib  /nix/store/0sy10rzrr8jzjlhzw9yc9zck8k0y5z8g-liblognorm-2.0.6/bin
patching script interpreter paths in /nix/store/0sy10rzrr8jzjlhzw9yc9zck8k0y5z8g-liblognorm-2.0.6
checking for references to /build in /nix/store/0sy10rzrr8jzjlhzw9yc9zck8k0y5z8g-liblognorm-2.0.6...
/nix/store/0sy10rzrr8jzjlhzw9yc9zck8k0y5z8g-liblognorm-2.0.6
```
