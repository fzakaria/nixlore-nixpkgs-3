From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.0.0 -> 11.1.0
Date: Sun, 29 Jul 2018 18:58:16 +0000
Message-ID: <44085.c408698042@nixpkgs.nixlore.dev>
In-Reply-To: <44085@nixpkgs.nixlore.dev>
References: <44085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44085#issuecomment-408698042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44085&attempt_id=6adf13aa-98b8-4771-bcbd-e70050777197)

Attempted: gitlab-runner

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/99kir5ilf343kyy1hm8q66whgj4z4pgs-gitlab-runner-11.1.0-bin
shrinking /nix/store/99kir5ilf343kyy1hm8q66whgj4z4pgs-gitlab-runner-11.1.0-bin/bin/gitlab-runner-helper
shrinking /nix/store/99kir5ilf343kyy1hm8q66whgj4z4pgs-gitlab-runner-11.1.0-bin/bin/scripts
shrinking /nix/store/99kir5ilf343kyy1hm8q66whgj4z4pgs-gitlab-runner-11.1.0-bin/bin/gitlab-runner
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/99kir5ilf343kyy1hm8q66whgj4z4pgs-gitlab-runner-11.1.0-bin/bin
patching script interpreter paths in /nix/store/99kir5ilf343kyy1hm8q66whgj4z4pgs-gitlab-runner-11.1.0-bin
checking for references to /build in /nix/store/99kir5ilf343kyy1hm8q66whgj4z4pgs-gitlab-runner-11.1.0-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/99kir5ilf343kyy1hm8q66whgj4z4pgs-gitlab-runner-11.1.0-bin
```
