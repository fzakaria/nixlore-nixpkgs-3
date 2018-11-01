From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Thu, 01 Nov 2018 17:30:07 +0000
Message-ID: <49595.c435119450@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435119450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49595&attempt_id=f1191b13-16ad-4f35-ad24-244692a205ec)

Attempted: circleci-cli, wuzz

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vy7gm4zkbcjwxgll9pk67g3wrp0i43pb-circleci-cli-0.1.3887-bin
shrinking /nix/store/vy7gm4zkbcjwxgll9pk67g3wrp0i43pb-circleci-cli-0.1.3887-bin/bin/circleci-cli
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vy7gm4zkbcjwxgll9pk67g3wrp0i43pb-circleci-cli-0.1.3887-bin/bin
patching script interpreter paths in /nix/store/vy7gm4zkbcjwxgll9pk67g3wrp0i43pb-circleci-cli-0.1.3887-bin
checking for references to /build in /nix/store/vy7gm4zkbcjwxgll9pk67g3wrp0i43pb-circleci-cli-0.1.3887-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/vy7gm4zkbcjwxgll9pk67g3wrp0i43pb-circleci-cli-0.1.3887-bin
/nix/store/i69lyz91diwrr6aim3fb8idd8jv59crq-wuzz-0.2.0-bin
```
