From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webmetro: init => unstable-20180426
Date: Sun, 20 May 2018 21:25:52 +0000
Message-ID: <39673.c390514011@nixpkgs.nixlore.dev>
In-Reply-To: <39673@nixpkgs.nixlore.dev>
References: <39673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39673#issuecomment-390514011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39673&attempt_id=3073bc5c-41cf-4f13-b6d9-e6b60c53b415)

Attempted: webmetro

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zq71a41r3m06q8jpxkdj6vh9miv8kk7r-webmetro-unstable-20180426
shrinking /nix/store/zq71a41r3m06q8jpxkdj6vh9miv8kk7r-webmetro-unstable-20180426/bin/webmetro
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq71a41r3m06q8jpxkdj6vh9miv8kk7r-webmetro-unstable-20180426/bin
patching script interpreter paths in /nix/store/zq71a41r3m06q8jpxkdj6vh9miv8kk7r-webmetro-unstable-20180426
checking for references to /build in /nix/store/zq71a41r3m06q8jpxkdj6vh9miv8kk7r-webmetro-unstable-20180426...
/nix/store/zq71a41r3m06q8jpxkdj6vh9miv8kk7r-webmetro-unstable-20180426
```
