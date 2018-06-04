From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haproxy 1.8.9
Date: Mon, 04 Jun 2018 20:24:02 +0000
Message-ID: <41466.c394486621@nixpkgs.nixlore.dev>
In-Reply-To: <41466@nixpkgs.nixlore.dev>
References: <41466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41466#issuecomment-394486621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41466&attempt_id=89a3a49c-32ff-45ea-b6c2-15ab0fdc00ec)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9/doc to /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9
shrinking /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9/sbin/haproxy
gzipping man pages under /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9/sbin
patching script interpreter paths in /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9
checking for references to /build in /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9...
moving /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9/sbin/* to /nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9/bin
/nix/store/ddvad5m093khg6px9wa05m82f86ipxrd-haproxy-1.8.9
```
