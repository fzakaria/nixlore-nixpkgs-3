From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setbfree: 0.8.7 -> 0.8.8
Date: Fri, 24 Aug 2018 03:29:30 +0000
Message-ID: <45537.c415640385@nixpkgs.nixlore.dev>
In-Reply-To: <45537@nixpkgs.nixlore.dev>
References: <45537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45537#issuecomment-415640385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45537&attempt_id=5c55a225-bae3-4652-8cc0-52f903a9f663)

Attempted: setbfree

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8
shrinking /nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8/lib/lv2/b_synth/b_synth.so
shrinking /nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8/lib/lv2/b_whirl/b_whirl.so
shrinking /nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8/bin/setBfree
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8/lib  /nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8/bin
patching script interpreter paths in /nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8
checking for references to /build in /nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8...
/nix/store/zi9qa60gny5vi2yffrxr30xpz4j91pib-setbfree-0.8.8
```
