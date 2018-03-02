From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.4.1 -> 6.6.0
Date: Fri, 02 Mar 2018 12:40:44 +0000
Message-ID: <36211.c369910715@nixpkgs.nixlore.dev>
In-Reply-To: <36211@nixpkgs.nixlore.dev>
References: <36211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36211#issuecomment-369910715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36211&attempt_id=5f884968-a5af-45c8-8256-b8103c6cf364)

Partial log (click to expand)
```
shrinking /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0/lib/mlt/libmltvideostab.so
shrinking /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0/lib/mlt/libmltvmfx.so
shrinking /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0/lib/mlt/libmltxine.so
shrinking /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0/lib/mlt/libmltxml.so
shrinking /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0/bin/.melt-wrapped
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0/lib  /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0/bin
patching script interpreter paths in /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0
checking for references to /build in /nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0...
/nix/store/qjy2n52qlnif123jrf18sv1dnnr511mn-mlt-6.6.0
```
