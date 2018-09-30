From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 1.8.2 -> 1.8.3
Date: Sun, 30 Sep 2018 03:06:13 +0000
Message-ID: <47547.c425690532@nixpkgs.nixlore.dev>
In-Reply-To: <47547@nixpkgs.nixlore.dev>
References: <47547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47547#issuecomment-425690532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47547&attempt_id=748fa7fa-2ab4-46b4-8068-6b83ff79e7d9)

Attempted: lz4

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z1z4wjx5lcpjz8k49602dqlmkh2j89sa-lz4-1.8.3/lib  /nix/store/z1z4wjx5lcpjz8k49602dqlmkh2j89sa-lz4-1.8.3/bin
patching script interpreter paths in /nix/store/z1z4wjx5lcpjz8k49602dqlmkh2j89sa-lz4-1.8.3
checking for references to /build in /nix/store/z1z4wjx5lcpjz8k49602dqlmkh2j89sa-lz4-1.8.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/p6kbarwy7lha9sngd5w24cw6i8k250lz-lz4-1.8.3-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p6kbarwy7lha9sngd5w24cw6i8k250lz-lz4-1.8.3-dev/lib
patching script interpreter paths in /nix/store/p6kbarwy7lha9sngd5w24cw6i8k250lz-lz4-1.8.3-dev
checking for references to /build in /nix/store/p6kbarwy7lha9sngd5w24cw6i8k250lz-lz4-1.8.3-dev...
/nix/store/z1z4wjx5lcpjz8k49602dqlmkh2j89sa-lz4-1.8.3
```
