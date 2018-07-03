From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: create compatibility symlink to fix desktop icon (18.03)
Date: Tue, 03 Jul 2018 22:46:34 +0000
Message-ID: <42847.c402313254@nixpkgs.nixlore.dev>
In-Reply-To: <42847@nixpkgs.nixlore.dev>
References: <42847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42847#issuecomment-402313254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42847&attempt_id=6636f0e0-3618-4a92-9d0f-be2aa75a5a1a)

Attempted: multimc

Partial log (click to expand)
```
shrinking /nix/store/rrcac7d2nhin7ich1iq8sfim3z7p2n2f-multimc-0.6.2/bin/libMultiMC_logic.so
shrinking /nix/store/rrcac7d2nhin7ich1iq8sfim3z7p2n2f-multimc-0.6.2/bin/libMultiMC_gui.so
shrinking /nix/store/rrcac7d2nhin7ich1iq8sfim3z7p2n2f-multimc-0.6.2/bin/.MultiMC-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rrcac7d2nhin7ich1iq8sfim3z7p2n2f-multimc-0.6.2/bin
patching script interpreter paths in /nix/store/rrcac7d2nhin7ich1iq8sfim3z7p2n2f-multimc-0.6.2
/nix/store/rrcac7d2nhin7ich1iq8sfim3z7p2n2f-multimc-0.6.2/MultiMC: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/rrcac7d2nhin7ich1iq8sfim3z7p2n2f-multimc-0.6.2...
postPatchMkspecs
/nix/store/rrcac7d2nhin7ich1iq8sfim3z7p2n2f-multimc-0.6.2
```
