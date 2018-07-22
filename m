From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.2 -> 3.11.3
Date: Sun, 22 Jul 2018 03:03:43 +0000
Message-ID: <43944.c406837605@nixpkgs.nixlore.dev>
In-Reply-To: <43944@nixpkgs.nixlore.dev>
References: <43944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43944#issuecomment-406837605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43944&attempt_id=5681f459-b6b3-40f8-8252-c5b06def520c)

Attempted: facter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3
shrinking /nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3/lib/libfacter.so.3.11.3
shrinking /nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3/bin/facter
gzipping man pages under /nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3/lib  /nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3/bin
patching script interpreter paths in /nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3
checking for references to /build in /nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3...
/nix/store/6x9azq79zg0jd67m0jgv7sclxhd3i4sp-facter-3.11.3
```
