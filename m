From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 35 -> 36
Date: Tue, 19 Jun 2018 23:07:11 +0000
Message-ID: <42282.c398573563@nixpkgs.nixlore.dev>
In-Reply-To: <42282@nixpkgs.nixlore.dev>
References: <42282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42282#issuecomment-398573563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42282&attempt_id=55e895f5-3c58-4f44-a724-87d4637f4a72)

Attempted: efivar

Partial log (click to expand)
```
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h1lyfw1w8jy466jqsmigi8yi9sn11gky-efivar-36-dev/lib
patching script interpreter paths in /nix/store/h1lyfw1w8jy466jqsmigi8yi9sn11gky-efivar-36-dev
checking for references to /build in /nix/store/h1lyfw1w8jy466jqsmigi8yi9sn11gky-efivar-36-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/0wbn9gv7vbl4ipq7011jahz4snwsxm6k-efivar-36-man
gzipping man pages under /nix/store/0wbn9gv7vbl4ipq7011jahz4snwsxm6k-efivar-36-man/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0wbn9gv7vbl4ipq7011jahz4snwsxm6k-efivar-36-man
checking for references to /build in /nix/store/0wbn9gv7vbl4ipq7011jahz4snwsxm6k-efivar-36-man...
/nix/store/9id78fkv7cf4bd6rwv06a0pz2dnr5ip3-efivar-36-bin
```
