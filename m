From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.5.0 -> 0.5.1
Date: Sun, 04 Mar 2018 04:15:31 +0000
Message-ID: <36271.c370200772@nixpkgs.nixlore.dev>
In-Reply-To: <36271@nixpkgs.nixlore.dev>
References: <36271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36271#issuecomment-370200772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36271&attempt_id=725303bc-cc6e-4b0d-bb7d-c59739dcff61)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0hvhxcg9i834y891aqwiwm3jsd9zqrs8-flameshot-0.5.1
shrinking /nix/store/0hvhxcg9i834y891aqwiwm3jsd9zqrs8-flameshot-0.5.1/bin/flameshot
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hvhxcg9i834y891aqwiwm3jsd9zqrs8-flameshot-0.5.1/bin
patching script interpreter paths in /nix/store/0hvhxcg9i834y891aqwiwm3jsd9zqrs8-flameshot-0.5.1
checking for references to /build in /nix/store/0hvhxcg9i834y891aqwiwm3jsd9zqrs8-flameshot-0.5.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/0hvhxcg9i834y891aqwiwm3jsd9zqrs8-flameshot-0.5.1
```
