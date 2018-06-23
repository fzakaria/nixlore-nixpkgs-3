From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcircuit: 3.9.73 -> 3.10.10
Date: Sat, 23 Jun 2018 11:31:07 +0000
Message-ID: <42418.c399668752@nixpkgs.nixlore.dev>
In-Reply-To: <42418@nixpkgs.nixlore.dev>
References: <42418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42418#issuecomment-399668752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42418&attempt_id=a56a7a35-d68a-4212-9491-53d026a303b3)

Attempted: xcircuit

Partial log (click to expand)
```
shrinking /nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10/lib/xcircuit-3.10/xcircuit.so
shrinking /nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10/lib/xcircuit-3.10/xcircexec
shrinking /nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10/lib/xcircuit-3.10/xcircdnull
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10/lib  /nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10/bin
patching script interpreter paths in /nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10
/nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10
/nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10/lib/xcircuit-3.10/tkcon.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10/bin/xcircuit: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rl0z1s01yhpymjwwi5w2gh9550cc6qai-xcircuit-3.10.10...
```
