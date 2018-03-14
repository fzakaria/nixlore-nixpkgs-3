From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix darwin build
Date: Wed, 14 Mar 2018 18:42:03 +0000
Message-ID: <37000.c373132336@nixpkgs.nixlore.dev>
In-Reply-To: <37000@nixpkgs.nixlore.dev>
References: <37000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37000#issuecomment-373132336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37000&attempt_id=8fb430a4-53f3-4901-a8f8-ed189a560bf5)

Attempted: glm

Partial log (click to expand)
```
'/private/tmp/nix-build-glm-0.9.8.5.drv-0/source/doc/theme' -> '/nix/store/nr1x2p751n7m4mrkp3623zimd4ll1pv4-glm-0.9.8.5-doc/share/doc/glm/theme'
'/private/tmp/nix-build-glm-0.9.8.5.drv-0/source/doc/theme/doxygen.css' -> '/nix/store/nr1x2p751n7m4mrkp3623zimd4ll1pv4-glm-0.9.8.5-doc/share/doc/glm/theme/doxygen.css'
'/private/tmp/nix-build-glm-0.9.8.5.drv-0/source/doc/theme/tabs.css' -> '/nix/store/nr1x2p751n7m4mrkp3623zimd4ll1pv4-glm-0.9.8.5-doc/share/doc/glm/theme/tabs.css'
post-installation fixup
Patching '/nix/store/212bhx934fghh1i26rx6xlch4jiq619w-glm-0.9.8.5/lib/pkgconfig/glm.pc' includedir to output /nix/store/212bhx934fghh1i26rx6xlch4jiq619w-glm-0.9.8.5
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/212bhx934fghh1i26rx6xlch4jiq619w-glm-0.9.8.5/lib
patching script interpreter paths in /nix/store/212bhx934fghh1i26rx6xlch4jiq619w-glm-0.9.8.5
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nr1x2p751n7m4mrkp3623zimd4ll1pv4-glm-0.9.8.5-doc
```
