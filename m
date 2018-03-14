From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argyllcms: 1.8.3 -> 2.0.0
Date: Wed, 14 Mar 2018 19:38:54 +0000
Message-ID: <36431.c373149267@nixpkgs.nixlore.dev>
In-Reply-To: <36431@nixpkgs.nixlore.dev>
References: <36431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36431#issuecomment-373149267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36431&attempt_id=d69759b0-8f05-493a-8f4f-6d27aa057035)

Attempted: displaycal, colord

Partial log (click to expand)
```
shrinking /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1/lib/colord-plugins/libcolord_sensor_camera.so
shrinking /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1/lib/libcolorhug.so.2.0.5
shrinking /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1/lib/libcolord.so.2.0.5
shrinking /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1/lib/libcolordprivate.so.2.0.5
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1/lib  /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1/libexec  /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1/bin
patching script interpreter paths in /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1
checking for references to /build in /nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1...
/nix/store/84q0yb1n87d17hsjgya4gqrll55jnrmf-python2.7-displaycal-3.2.4.0
/nix/store/637659rpj3kk91law6l86k8pkszxw330-colord-1.4.1
```
