From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.14 -> 3.3.15
Date: Thu, 31 May 2018 18:41:59 +0000
Message-ID: <41324.c393635094@nixpkgs.nixlore.dev>
In-Reply-To: <41324@nixpkgs.nixlore.dev>
References: <41324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41324#issuecomment-393635094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41324&attempt_id=b6b8607c-6023-41b3-94bb-fce42aaec406)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/bin/free
shrinking /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/bin/ps
shrinking /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/lib/libprocps.so.7.1.0
gzipping man pages under /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/lib  /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/bin  /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/sbin
patching script interpreter paths in /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15
checking for references to /build in /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15...
moving /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/sbin/* to /nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15/bin
/nix/store/098x1s0hk8szsg6v473p6idqb00fbfpj-procps-3.3.15
```
