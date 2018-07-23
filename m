From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Mon, 23 Jul 2018 02:50:43 +0000
Message-ID: <43972.c406924341@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#issuecomment-406924341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43972&attempt_id=04741e10-e89f-47b8-979b-a47c6ad8d7d9)

Attempted: pipenv, python

Partial log (click to expand)
```
Installing collected packages: requests
Successfully installed requests-2.19.1
/private/tmp/nix-build-python3.6-requests-2.19.1.drv-0/requests-2.19.1
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bnzrzdxggg2azawbag82zyqpb938scm-python3.6-requests-2.19.1/lib
patching script interpreter paths in /nix/store/1bnzrzdxggg2azawbag82zyqpb938scm-python3.6-requests-2.19.1
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
cannot build derivation '/nix/store/8qbjw7pkj9zn6f7wh7b494gpcma25j78-pipenv-2018.7.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8qbjw7pkj9zn6f7wh7b494gpcma25j78-pipenv-2018.7.1.drv' failed
```
