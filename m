From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] openssl{,1_1_0} update (1.0.2o, 1.1.0h)
Date: Tue, 27 Mar 2018 23:24:46 +0000
Message-ID: <37948.c376707920@nixpkgs.nixlore.dev>
In-Reply-To: <37948@nixpkgs.nixlore.dev>
References: <37948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37948#issuecomment-376707920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37948&attempt_id=4f490958-c3f3-43a6-9722-f75c816ad0e4)

Attempted: openssl, openssl_1_1_0

Partial log (click to expand)
```
checking for references to /build in /nix/store/iz7c1np4i5jgz62d51m32x0zicdix86x-openssl-1.1.0h...
shrinking RPATHs of ELF executables and libraries in /nix/store/9jzsx8ry2vp7xidh2a44vbd8x9rc899b-openssl-1.1.0h-man
gzipping man pages under /nix/store/9jzsx8ry2vp7xidh2a44vbd8x9rc899b-openssl-1.1.0h-man/share/man/
patching script interpreter paths in /nix/store/9jzsx8ry2vp7xidh2a44vbd8x9rc899b-openssl-1.1.0h-man
checking for references to /build in /nix/store/9jzsx8ry2vp7xidh2a44vbd8x9rc899b-openssl-1.1.0h-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/jd982054pmi7xxhja19cp1rhnqqfwqgx-openssl-1.1.0h-debug
patching script interpreter paths in /nix/store/jd982054pmi7xxhja19cp1rhnqqfwqgx-openssl-1.1.0h-debug
checking for references to /build in /nix/store/jd982054pmi7xxhja19cp1rhnqqfwqgx-openssl-1.1.0h-debug...
/nix/store/j6rrvf5pkwhkb6jy50kaprcqbpnzqjyp-openssl-1.0.2o-bin
/nix/store/kv10cq4vy2n4x68ndavv4qhblw87zxqx-openssl-1.1.0h-bin
```
