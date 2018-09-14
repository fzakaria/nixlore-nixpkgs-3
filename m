From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Fri, 14 Sep 2018 00:10:25 +0000
Message-ID: <46365.c421190398@nixpkgs.nixlore.dev>
In-Reply-To: <46365@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#issuecomment-421190398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46365&attempt_id=77294b0f-d650-4432-a015-9ab485db0548)

Attempted: bookworm, quilter, notejot, taxi, meteo, hashit, vocal, aesop

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/ah9cf4sqm1rhr8n5hz0jgwcy6vqjn9jk-vocal-2.2.0/bin/com.github.needle-and-thread.vocal
shrinking RPATHs of ELF executables and libraries in /nix/store/ah9cf4sqm1rhr8n5hz0jgwcy6vqjn9jk-vocal-2.2.0
shrinking /nix/store/ah9cf4sqm1rhr8n5hz0jgwcy6vqjn9jk-vocal-2.2.0/bin/.com.github.needle-and-thread.vocal-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ah9cf4sqm1rhr8n5hz0jgwcy6vqjn9jk-vocal-2.2.0/bin
patching script interpreter paths in /nix/store/ah9cf4sqm1rhr8n5hz0jgwcy6vqjn9jk-vocal-2.2.0
checking for references to /build in /nix/store/ah9cf4sqm1rhr8n5hz0jgwcy6vqjn9jk-vocal-2.2.0...
error: build of '/nix/store/lq0la44m1nqbz2bghdxyi254g1ppzkx8-bookworm-1.0.0.drv' failed
```
