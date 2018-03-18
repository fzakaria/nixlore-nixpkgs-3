From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Sun, 18 Mar 2018 20:53:03 +0000
Message-ID: <37337.c374045897@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337#issuecomment-374045897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37337&attempt_id=32d22f1e-4a8e-4bb2-9e4f-37796cf189ab)

Attempted: ceph, dvdisaster, nethack, pond, stdenv

The following builds were skipped because they don't evaluate on aarch64-linux: pharo, robo3t

Partial log (click to expand)
```
 static Agraph_t *G;  /* Current graph */
                  ^
  CCLD     graphml2gv
false -Tps -man ./gc.1 | false - - >gc.1.pdf
building of '/nix/store/px90qwn2x193y5lbhwq8czv123ddi704-graphviz-2.40.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/g50jmrf6bgl2y6c3lmwa80vqrbvcyvy9-vala-0.38.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vm3m663racqvpkvs8q6zap43qgg5knh2-dconf-0.26.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vj6g7lnyplz09g59vp70ifp7yhq9a5np-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mrp84wcscdys85r2l9c3a4l5m6pc02j1-pond-20150830-bce6e0d.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gkybydx8n4686p5lz56yq7wf5bfcpjim-ceph-12.2.2.drv', '/nix/store/mrp84wcscdys85r2l9c3a4l5m6pc02j1-pond-20150830-bce6e0d.drv' failed
```
