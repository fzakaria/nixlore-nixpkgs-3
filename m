From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mattermost-api: skip check
Date: Tue, 21 Aug 2018 00:49:31 +0000
Message-ID: <45053.c414512290@nixpkgs.nixlore.dev>
In-Reply-To: <45053@nixpkgs.nixlore.dev>
References: <45053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45053#issuecomment-414512290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45053&attempt_id=2bfbe610-33e5-4643-89cb-c04a6bc1bb2e)

Attempted: haskellPackages.mattermost-api

Partial log (click to expand)
```
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/riwzipsf3nwwfvg0pl2g77mzm8k8znmi-mattermost-api-40900.1.0/lib
patching script interpreter paths in /nix/store/riwzipsf3nwwfvg0pl2g77mzm8k8znmi-mattermost-api-40900.1.0
checking for references to /build in /nix/store/riwzipsf3nwwfvg0pl2g77mzm8k8znmi-mattermost-api-40900.1.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/5s8x379fab3z6vq4v3d723r6lq77kwzf-mattermost-api-40900.1.0-doc
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5s8x379fab3z6vq4v3d723r6lq77kwzf-mattermost-api-40900.1.0-doc
checking for references to /build in /nix/store/5s8x379fab3z6vq4v3d723r6lq77kwzf-mattermost-api-40900.1.0-doc...
/nix/store/riwzipsf3nwwfvg0pl2g77mzm8k8znmi-mattermost-api-40900.1.0
```
