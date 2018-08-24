From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: init at 1.0.5
Date: Fri, 24 Aug 2018 02:32:09 +0000
Message-ID: <45361.c415632586@nixpkgs.nixlore.dev>
In-Reply-To: <45361@nixpkgs.nixlore.dev>
References: <45361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45361#issuecomment-415632586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45361&attempt_id=17746f84-8f38-41fc-8b3e-5fdb4fa1b68d)

Attempted: wabt

Partial log (click to expand)
```
shrinking /nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5/bin/wasm-opcodecnt
shrinking /nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5/bin/wat2wasm
shrinking /nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5/bin/spectest-interp
shrinking /nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5/bin/wasm-interp
shrinking /nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5/bin/wasm-objdump
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5/bin
patching script interpreter paths in /nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5
checking for references to /build in /nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5...
/nix/store/jz523nwaz8wmx5n0xpi1nxvjdg90j7fb-wabt-1.0.5
```
