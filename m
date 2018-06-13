From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.4.0 -> 0.5.0
Date: Wed, 13 Jun 2018 17:53:34 +0000
Message-ID: <41936.c397028034@nixpkgs.nixlore.dev>
In-Reply-To: <41936@nixpkgs.nixlore.dev>
References: <41936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41936#issuecomment-397028034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41936&attempt_id=54976149-ab9e-4877-83cf-df8071bd9009)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14j32xf27sd34vpbxazdqqrm4dab296x-skim-0.5.0/bin
patching script interpreter paths in /nix/store/14j32xf27sd34vpbxazdqqrm4dab296x-skim-0.5.0
/nix/store/14j32xf27sd34vpbxazdqqrm4dab296x-skim-0.5.0/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/14j32xf27sd34vpbxazdqqrm4dab296x-skim-0.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/hayl8q01jazlk0rba3jc3ykwsl24rdzx-skim-0.5.0-vim
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hayl8q01jazlk0rba3jc3ykwsl24rdzx-skim-0.5.0-vim
checking for references to /build in /nix/store/hayl8q01jazlk0rba3jc3ykwsl24rdzx-skim-0.5.0-vim...
/nix/store/14j32xf27sd34vpbxazdqqrm4dab296x-skim-0.5.0
```
