From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: fix build with Qt 5.11, fix desktop icon
Date: Mon, 25 Jun 2018 09:51:58 +0000
Message-ID: <42432.c399896457@nixpkgs.nixlore.dev>
In-Reply-To: <42432@nixpkgs.nixlore.dev>
References: <42432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42432#issuecomment-399896457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42432&attempt_id=d8be8c01-751c-4182-9c84-5a480bfa2078)

Attempted: multimc

Partial log (click to expand)
```
shrinking /nix/store/6f6d1v2mlm60la4fx8nmlqh27svpdmcp-multimc-unstable-2018-06-04/bin/libMultiMC_logic.so
shrinking /nix/store/6f6d1v2mlm60la4fx8nmlqh27svpdmcp-multimc-unstable-2018-06-04/bin/.MultiMC-wrapped
shrinking /nix/store/6f6d1v2mlm60la4fx8nmlqh27svpdmcp-multimc-unstable-2018-06-04/bin/libMultiMC_gui.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6f6d1v2mlm60la4fx8nmlqh27svpdmcp-multimc-unstable-2018-06-04/bin
patching script interpreter paths in /nix/store/6f6d1v2mlm60la4fx8nmlqh27svpdmcp-multimc-unstable-2018-06-04
/nix/store/6f6d1v2mlm60la4fx8nmlqh27svpdmcp-multimc-unstable-2018-06-04/MultiMC: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6f6d1v2mlm60la4fx8nmlqh27svpdmcp-multimc-unstable-2018-06-04...
postPatchMkspecs
/nix/store/6f6d1v2mlm60la4fx8nmlqh27svpdmcp-multimc-unstable-2018-06-04
```
