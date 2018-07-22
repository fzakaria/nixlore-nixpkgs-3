From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Sun, 22 Jul 2018 18:17:09 +0000
Message-ID: <43972.c406886227@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#issuecomment-406886227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43972&attempt_id=230fbd97-474a-4bb5-9695-69b6815da4af)

Attempted: pipenv, python

Partial log (click to expand)
```
Installing collected packages: requests
Successfully installed requests-2.19.1
/private/tmp/nix-build-python3.6-requests-2.19.1.drv-0/requests-2.19.1
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf176ifs9qj4b5rd69l9d391l7hfxprx-python3.6-requests-2.19.1/lib
patching script interpreter paths in /nix/store/lf176ifs9qj4b5rd69l9d391l7hfxprx-python3.6-requests-2.19.1
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
cannot build derivation '/nix/store/m09lhmcaqzsl57sjgl44wmbc5a9pdx5h-pipenv-2018.7.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/m09lhmcaqzsl57sjgl44wmbc5a9pdx5h-pipenv-2018.7.1.drv' failed
```
