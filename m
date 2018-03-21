From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: 4.6.0 -> 4.6.1
Date: Wed, 21 Mar 2018 02:31:56 +0000
Message-ID: <37518.c374818486@nixpkgs.nixlore.dev>
In-Reply-To: <37518@nixpkgs.nixlore.dev>
References: <37518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37518#issuecomment-374818486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37518&attempt_id=5e526719-a776-441c-ac7e-0d702ae6862d)

Attempted: netcdf

Partial log (click to expand)
```
shrinking /nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1/lib/libbzip2.so
shrinking /nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1/lib/libmisc.so
shrinking /nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1/lib/libnetcdf.so.13.1.1
gzipping man pages under /nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1/lib  /nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1/bin
patching script interpreter paths in /nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1
/nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1/bin/nc-config: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1...
/nix/store/09anigc7d9j4sd5zkq6ckd66my5gddnf-netcdf-4.6.1
```
