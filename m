From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Wed, 03 Oct 2018 18:50:29 +0000
Message-ID: <47780.c426754478@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-426754478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47780&attempt_id=67c64548-7c4c-42a9-91f4-aa4e68bba05f)

Attempted: iptables

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kv4pn3yg23avnbjvkb015qi08dv3aw2x-iptables-1.8.0/lib  /nix/store/kv4pn3yg23avnbjvkb015qi08dv3aw2x-iptables-1.8.0/bin  /nix/store/kv4pn3yg23avnbjvkb015qi08dv3aw2x-iptables-1.8.0/sbin
patching script interpreter paths in /nix/store/kv4pn3yg23avnbjvkb015qi08dv3aw2x-iptables-1.8.0
checking for references to /build in /nix/store/kv4pn3yg23avnbjvkb015qi08dv3aw2x-iptables-1.8.0...
moving /nix/store/kv4pn3yg23avnbjvkb015qi08dv3aw2x-iptables-1.8.0/sbin/* to /nix/store/kv4pn3yg23avnbjvkb015qi08dv3aw2x-iptables-1.8.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/caxjn5f8jk70q9ras4i1brsb988ypczw-iptables-1.8.0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/caxjn5f8jk70q9ras4i1brsb988ypczw-iptables-1.8.0-dev/lib
patching script interpreter paths in /nix/store/caxjn5f8jk70q9ras4i1brsb988ypczw-iptables-1.8.0-dev
checking for references to /build in /nix/store/caxjn5f8jk70q9ras4i1brsb988ypczw-iptables-1.8.0-dev...
/nix/store/kv4pn3yg23avnbjvkb015qi08dv3aw2x-iptables-1.8.0
```
