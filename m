From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.1.0 -> 11.2.0
Date: Wed, 22 Aug 2018 20:47:48 +0000
Message-ID: <45479.c415174332@nixpkgs.nixlore.dev>
In-Reply-To: <45479@nixpkgs.nixlore.dev>
References: <45479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45479#issuecomment-415174332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45479&attempt_id=47580067-a93a-42bf-a146-4e8bafb2a771)

Attempted: gitlab-runner

Partial log (click to expand)
```
shrinking /nix/store/7c3p7bb9lzw1v1sg15cfv4xfyhvbgz4b-gitlab-runner-11.2.0-bin/bin/gitlab-runner
shrinking /nix/store/7c3p7bb9lzw1v1sg15cfv4xfyhvbgz4b-gitlab-runner-11.2.0-bin/bin/gitlab-runner-helper
shrinking /nix/store/7c3p7bb9lzw1v1sg15cfv4xfyhvbgz4b-gitlab-runner-11.2.0-bin/bin/scripts
shrinking /nix/store/7c3p7bb9lzw1v1sg15cfv4xfyhvbgz4b-gitlab-runner-11.2.0-bin/bin/pull-images-for-tests
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/7c3p7bb9lzw1v1sg15cfv4xfyhvbgz4b-gitlab-runner-11.2.0-bin/bin
patching script interpreter paths in /nix/store/7c3p7bb9lzw1v1sg15cfv4xfyhvbgz4b-gitlab-runner-11.2.0-bin
checking for references to /build in /nix/store/7c3p7bb9lzw1v1sg15cfv4xfyhvbgz4b-gitlab-runner-11.2.0-bin...
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
/nix/store/7c3p7bb9lzw1v1sg15cfv4xfyhvbgz4b-gitlab-runner-11.2.0-bin
```
