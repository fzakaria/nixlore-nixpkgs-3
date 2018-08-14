From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratpoints: 2.1.3 -> 2.1.3.p4; add darwin support
Date: Tue, 14 Aug 2018 04:47:31 +0000
Message-ID: <45009.c412753514@nixpkgs.nixlore.dev>
In-Reply-To: <45009@nixpkgs.nixlore.dev>
References: <45009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45009#issuecomment-412753514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45009&attempt_id=3c4694f8-8d2d-459f-a317-28b2fd4be2c2)

Attempted: ratpoints

Partial log (click to expand)
```
cp libratpoints.a /nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4/lib/
chmod 644 /nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4/lib/libratpoints.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4
shrinking /nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4/bin/ratpoints
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4/lib  /nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4/bin
patching script interpreter paths in /nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4
checking for references to /build in /nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4...
/nix/store/i601z28apwjla4453cgkak3n9g0dljnv-ratpoints-2.1.3.p4
```
