From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oprofile: 1.2.0 -> 1.3.0
Date: Wed, 08 Aug 2018 20:53:42 +0000
Message-ID: <44733.c411548673@nixpkgs.nixlore.dev>
In-Reply-To: <44733@nixpkgs.nixlore.dev>
References: <44733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44733#issuecomment-411548673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44733&attempt_id=c0c553ca-5c1e-4196-a97c-a9ba55190e9a)

Attempted: oprofile

Partial log (click to expand)
```
shrinking /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0/bin/opannotate
shrinking /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0/bin/ophelp
shrinking /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0/bin/oparchive
shrinking /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0/bin/ocount
shrinking /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0/bin/opreport
gzipping man pages under /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0/lib  /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0/bin
patching script interpreter paths in /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0
checking for references to /build in /nix/store/rcc1qxr0yx40xzxg0r9zn709ajam0sff-oprofile-1.3.0...
```
