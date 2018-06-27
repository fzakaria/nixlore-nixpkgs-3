From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird-emu: init at 1.4
Date: Wed, 27 Jun 2018 19:10:33 +0000
Message-ID: <42663.c400796584@nixpkgs.nixlore.dev>
In-Reply-To: <42663@nixpkgs.nixlore.dev>
References: <42663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42663#issuecomment-400796584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42663&attempt_id=d77948af-c85b-40a8-83db-7c8b2bb37c37)

Attempted: firebird-emu

Partial log (click to expand)
```
shrinking /nix/store/x94d9d3vyys12rsx232063j0x9pa4ifj-firebird-emu-1.4/bin/firebird-emu
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x94d9d3vyys12rsx232063j0x9pa4ifj-firebird-emu-1.4/bin
patching script interpreter paths in /nix/store/x94d9d3vyys12rsx232063j0x9pa4ifj-firebird-emu-1.4
/nix/store/x94d9d3vyys12rsx232063j0x9pa4ifj-firebird-emu-1.4/bin/firebird-send: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x94d9d3vyys12rsx232063j0x9pa4ifj-firebird-emu-1.4...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/x94d9d3vyys12rsx232063j0x9pa4ifj-firebird-emu-1.4
```
