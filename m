From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itstool: 2.0.2 -> 2.0.4
Date: Thu, 15 Mar 2018 02:07:50 +0000
Message-ID: <37028.c373236363@nixpkgs.nixlore.dev>
In-Reply-To: <37028@nixpkgs.nixlore.dev>
References: <37028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37028#issuecomment-373236363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37028&attempt_id=4cfb0104-1630-44c0-bb4a-fc679a24db5c)

Attempted: itstool

Partial log (click to expand)
```
make[2]: Leaving directory '/build/itstool-2.0.4'
make[1]: Leaving directory '/build/itstool-2.0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f4y7qf64iwqndxgj3jf1r77c5fm21dnr-itstool-2.0.4
gzipping man pages under /nix/store/f4y7qf64iwqndxgj3jf1r77c5fm21dnr-itstool-2.0.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4y7qf64iwqndxgj3jf1r77c5fm21dnr-itstool-2.0.4/bin
patching script interpreter paths in /nix/store/f4y7qf64iwqndxgj3jf1r77c5fm21dnr-itstool-2.0.4
checking for references to /build in /nix/store/f4y7qf64iwqndxgj3jf1r77c5fm21dnr-itstool-2.0.4...
/nix/store/f4y7qf64iwqndxgj3jf1r77c5fm21dnr-itstool-2.0.4
```
