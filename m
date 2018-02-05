From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] assaultcube: init at official master branch , rev = "9f537b0876a39d7686e773040469fbb1417de18b"
Date: Mon, 05 Feb 2018 13:57:44 +0000
Message-ID: <34623.c363091742@nixpkgs.nixlore.dev>
In-Reply-To: <34623@nixpkgs.nixlore.dev>
References: <34623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34623#issuecomment-363091742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34623&attempt_id=87414489-4a0e-40b9-b9bd-e86dd2d68036)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b8bkwf6l68310m40z23lii0v1iap2iar-assaultcube
shrinking /nix/store/b8bkwf6l68310m40z23lii0v1iap2iar-assaultcube/bin/ac_server
shrinking /nix/store/b8bkwf6l68310m40z23lii0v1iap2iar-assaultcube/bin/ac_client
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8bkwf6l68310m40z23lii0v1iap2iar-assaultcube/bin
patching script interpreter paths in /nix/store/b8bkwf6l68310m40z23lii0v1iap2iar-assaultcube
checking for references to /build in /nix/store/b8bkwf6l68310m40z23lii0v1iap2iar-assaultcube...
/nix/store/b8bkwf6l68310m40z23lii0v1iap2iar-assaultcube
```
