From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.29.1 -> 1.30.0
Date: Fri, 26 Oct 2018 12:23:07 +0000
Message-ID: <49145.c433389713@nixpkgs.nixlore.dev>
In-Reply-To: <49145@nixpkgs.nixlore.dev>
References: <49145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49145#issuecomment-433389713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49145&attempt_id=0d23f716-c9a8-45bd-8185-21fa561b0fa3)

Attempted: rustc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l2apy6cp27r7x62a54lk1v356fxk59ny-rustc-1.30.0-man
gzipping man pages under /nix/store/l2apy6cp27r7x62a54lk1v356fxk59ny-rustc-1.30.0-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l2apy6cp27r7x62a54lk1v356fxk59ny-rustc-1.30.0-man
checking for references to /build in /nix/store/l2apy6cp27r7x62a54lk1v356fxk59ny-rustc-1.30.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/yignkx5sjcj6qjfhm5mqsk3x6vkprgva-rustc-1.30.0-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yignkx5sjcj6qjfhm5mqsk3x6vkprgva-rustc-1.30.0-doc
checking for references to /build in /nix/store/yignkx5sjcj6qjfhm5mqsk3x6vkprgva-rustc-1.30.0-doc...
/nix/store/ichjgdq9pznhcbqpdw1b9wspq416bbgz-rustc-1.30.0
```
