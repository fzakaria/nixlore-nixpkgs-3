From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.2.0 -> 0.3.0
Date: Wed, 09 May 2018 07:54:06 +0000
Message-ID: <40206.c387653935@nixpkgs.nixlore.dev>
In-Reply-To: <40206@nixpkgs.nixlore.dev>
References: <40206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40206#issuecomment-387653935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40206&attempt_id=94e0c121-ecd3-4460-81d3-040d301595b3)

Attempted: bat

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8xzcypbngyx4n9jygns9w847khqda796-bat-0.3.0
shrinking /nix/store/8xzcypbngyx4n9jygns9w847khqda796-bat-0.3.0/bin/bat
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xzcypbngyx4n9jygns9w847khqda796-bat-0.3.0/bin
patching script interpreter paths in /nix/store/8xzcypbngyx4n9jygns9w847khqda796-bat-0.3.0
checking for references to /build in /nix/store/8xzcypbngyx4n9jygns9w847khqda796-bat-0.3.0...
/nix/store/8xzcypbngyx4n9jygns9w847khqda796-bat-0.3.0
```
