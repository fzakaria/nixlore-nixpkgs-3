From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-imerge: 1.0.0 -> 1.1.0
Date: Fri, 07 Sep 2018 05:31:26 +0000
Message-ID: <46281.c419327548@nixpkgs.nixlore.dev>
In-Reply-To: <46281@nixpkgs.nixlore.dev>
References: <46281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46281#issuecomment-419327548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46281&attempt_id=fe59a4d4-49f6-4d65-b2a6-2ef9e6a76dc7)

Attempted: gitAndTools.git-imerge

Partial log (click to expand)
```
install git-imerge /nix/store/gx5izz6rxk6z2gwpy2zmpk4dqnyanqmc-git-imerge-1.1.0/bin
cp -f git-imerge.bashcomplete /nix/store/gx5izz6rxk6z2gwpy2zmpk4dqnyanqmc-git-imerge-1.1.0/etc/bash_completion.d/git-imerge
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gx5izz6rxk6z2gwpy2zmpk4dqnyanqmc-git-imerge-1.1.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gx5izz6rxk6z2gwpy2zmpk4dqnyanqmc-git-imerge-1.1.0/bin
patching script interpreter paths in /nix/store/gx5izz6rxk6z2gwpy2zmpk4dqnyanqmc-git-imerge-1.1.0
/nix/store/gx5izz6rxk6z2gwpy2zmpk4dqnyanqmc-git-imerge-1.1.0/bin/git-imerge: interpreter directive changed from " /usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/gx5izz6rxk6z2gwpy2zmpk4dqnyanqmc-git-imerge-1.1.0...
/nix/store/gx5izz6rxk6z2gwpy2zmpk4dqnyanqmc-git-imerge-1.1.0
```
