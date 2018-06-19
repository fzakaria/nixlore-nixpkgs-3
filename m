From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 3.0.2 -> 3.0.3
Date: Tue, 19 Jun 2018 19:19:00 +0000
Message-ID: <42258.c398514141@nixpkgs.nixlore.dev>
In-Reply-To: <42258@nixpkgs.nixlore.dev>
References: <42258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42258#issuecomment-398514141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42258&attempt_id=07ca2f0f-b8d6-4af2-9832-27938dbe1828)

Attempted: godot

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vbm5hm5h09kc2b5aws2jslrsc3dzvzi3-godot-3.0.3-dev
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vbm5hm5h09kc2b5aws2jslrsc3dzvzi3-godot-3.0.3-dev
checking for references to /build in /nix/store/vbm5hm5h09kc2b5aws2jslrsc3dzvzi3-godot-3.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8pzlnj586h371xqklddq6nvrs6vxpzhv-godot-3.0.3-man
gzipping man pages under /nix/store/8pzlnj586h371xqklddq6nvrs6vxpzhv-godot-3.0.3-man/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8pzlnj586h371xqklddq6nvrs6vxpzhv-godot-3.0.3-man
checking for references to /build in /nix/store/8pzlnj586h371xqklddq6nvrs6vxpzhv-godot-3.0.3-man...
/nix/store/4hkbcbl0sgbd9npxsdf1qyn46k7npxgg-godot-3.0.3
```
