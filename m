From: "nougad" <nougad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Wed, 06 Nov 2013 12:48:35 +0000
Message-ID: <1157.c27870438@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27870438
X-GitHub-Login: nougad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, it seams that I doing something wrong:

```
$ nix-env -i ghc-7.6.3
...
configuring
configure flags: --prefix=/nix/store/r6gav3xa0z2ji1is6pa8gxzz0kgcd8gs-ghc-7.6.3 --with-gcc=/nix/store/smk3x4shm3c9s6cz263qhkdjy8yinkcb-gcc-wrapper-4.6.3/bin/gcc --macosx-deployment-target=10.5
configure: error: unrecognized option: `--macosx-deployment-target=10.5'
Try `./configure --help' for more information
```
