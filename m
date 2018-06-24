From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cherry-pick pgmanage-10.3.0 on release-18.03
Date: Sun, 24 Jun 2018 20:30:05 +0000
Message-ID: <42427.c399785344@nixpkgs.nixlore.dev>
In-Reply-To: <42427@nixpkgs.nixlore.dev>
References: <42427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42427#issuecomment-399785344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42427&attempt_id=e6461a55-bda6-4204-ae8e-c12eae5ab7be)

Attempted: pgmanage

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0
shrinking /nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0/sbin/pgmanage
gzipping man pages under /nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0/sbin
patching script interpreter paths in /nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0
checking for references to /build in /nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0...
moving /nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0/sbin/* to /nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0/bin
/nix/store/n3my4mxyr8g6h2jyrxp1v84lg25mzykw-pgmanage-10.3.0
```
