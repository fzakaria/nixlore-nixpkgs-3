From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: 0.1.0 -> 1.0.0
Date: Tue, 03 Jul 2018 22:58:46 +0000
Message-ID: <42954.c402315211@nixpkgs.nixlore.dev>
In-Reply-To: <42954@nixpkgs.nixlore.dev>
References: <42954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42954#issuecomment-402315211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42954&attempt_id=a4b88eba-66c0-4f42-953f-7f5ce8322290)

Attempted: libaom

Partial log (click to expand)
```
-- Installing: /nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0/bin/aomenc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0
shrinking /nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0/bin/aomdec
shrinking /nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0/bin/aomenc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0/lib  /nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0/bin
patching script interpreter paths in /nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0
checking for references to /build in /nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0...
/nix/store/87vxcx96k6pviil51smm7493lpbvw8gm-libaom-1.0.0
```
