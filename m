From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.4 -> 0.9.5
Date: Thu, 09 Aug 2018 05:59:26 +0000
Message-ID: <44776.c411646079@nixpkgs.nixlore.dev>
In-Reply-To: <44776@nixpkgs.nixlore.dev>
References: <44776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44776#issuecomment-411646079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44776&attempt_id=c29dafae-6baf-4004-be2b-70ccbe6733a9)

Attempted: joker

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ijay26iz8rd5w2my1xxymq66bis788l1-joker-0.9.5-bin
shrinking /nix/store/ijay26iz8rd5w2my1xxymq66bis788l1-joker-0.9.5-bin/bin/joker
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijay26iz8rd5w2my1xxymq66bis788l1-joker-0.9.5-bin/bin
patching script interpreter paths in /nix/store/ijay26iz8rd5w2my1xxymq66bis788l1-joker-0.9.5-bin
checking for references to /build in /nix/store/ijay26iz8rd5w2my1xxymq66bis788l1-joker-0.9.5-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/ijay26iz8rd5w2my1xxymq66bis788l1-joker-0.9.5-bin
```
