From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Sun, 22 Jul 2018 17:32:57 +0000
Message-ID: <43969.c406883587@nixpkgs.nixlore.dev>
In-Reply-To: <43969@nixpkgs.nixlore.dev>
References: <43969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43969#issuecomment-406883587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43969&attempt_id=14ef0eb3-9f78-4e71-96d1-8ef07c40b315)

Attempted: pipenv, python

Partial log (click to expand)
```
Installing collected packages: requests
Successfully installed requests-2.19.1
/private/tmp/nix-build-python3.6-requests-2.19.1.drv-0/requests-2.19.1
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yxbp7snbwbn4xzks8dz9305yaca9r3x-python3.6-requests-2.19.1/lib
patching script interpreter paths in /nix/store/6yxbp7snbwbn4xzks8dz9305yaca9r3x-python3.6-requests-2.19.1
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
cannot build derivation '/nix/store/dgi43b6ws698r4pkx2qw7if62rvjqzk7-pipenv-2018.7.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dgi43b6ws698r4pkx2qw7if62rvjqzk7-pipenv-2018.7.1.drv' failed
```
