From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: svn-5576 -> 0.5.1
Date: Wed, 22 Aug 2018 18:05:51 +0000
Message-ID: <45465.c415125418@nixpkgs.nixlore.dev>
In-Reply-To: <45465@nixpkgs.nixlore.dev>
References: <45465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45465#issuecomment-415125418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45465&attempt_id=aa3de27a-e986-450d-b8ba-b02b3d4422ed)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1/lib64/navit/osd/libosd_core.so
shrinking /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1/bin/navit
shrinking /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1/bin/maptool
gzipping man pages under /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1/lib64  /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1/bin
patching script interpreter paths in /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1
checking for references to /build in /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1...
moving /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1/lib64/* to /nix/store/flsmxbahsz0mpnfnyf17dwcb7fxjfpn5-navit-0.5.1/lib
postPatchMkspecs
```
