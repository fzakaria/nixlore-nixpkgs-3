From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 1.0.33 -> 10.0.34
Date: Tue, 12 Jun 2018 20:05:50 +0000
Message-ID: <41899.c396716085@nixpkgs.nixlore.dev>
In-Reply-To: <41899@nixpkgs.nixlore.dev>
References: <41899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41899#issuecomment-396716085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41899&attempt_id=35eb5373-4311-46c0-b54c-c3709ea7acec)

Attempted: tinc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34
shrinking /nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34/sbin/tincd
gzipping man pages under /nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34/sbin
patching script interpreter paths in /nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34
checking for references to /build in /nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34...
moving /nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34/sbin/* to /nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34/bin
/nix/store/d8xq32c06ykzg8l1awwbaf7hljl7cxdx-tinc-1.0.34
```
