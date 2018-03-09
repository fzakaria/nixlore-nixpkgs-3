From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:05:34 +0000
Message-ID: <35581.c371783034@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371783034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=ecc3ebdb-3839-4fb7-9db0-bb723dbf14a8)

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fvji9jwhfyrfx06q8bzzgwkbqhjml2gw-lua5.1-bit32-5.3.0
shrinking /nix/store/fvji9jwhfyrfx06q8bzzgwkbqhjml2gw-lua5.1-bit32-5.3.0/lib/lua/5.1/bit32.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvji9jwhfyrfx06q8bzzgwkbqhjml2gw-lua5.1-bit32-5.3.0/lib 
patching script interpreter paths in /nix/store/fvji9jwhfyrfx06q8bzzgwkbqhjml2gw-lua5.1-bit32-5.3.0
checking for references to /tmp/nix-build-lua5.1-bit32-5.3.0.drv-0 in /nix/store/fvji9jwhfyrfx06q8bzzgwkbqhjml2gw-lua5.1-bit32-5.3.0...
/nix/store/fvji9jwhfyrfx06q8bzzgwkbqhjml2gw-lua5.1-bit32-5.3.0
```
