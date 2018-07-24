From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ycmd: 2018-06-14 -> 2018-07-24
Date: Tue, 24 Jul 2018 21:00:42 +0000
Message-ID: <44063.c407550605@nixpkgs.nixlore.dev>
In-Reply-To: <44063@nixpkgs.nixlore.dev>
References: <44063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44063#issuecomment-407550605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44063&attempt_id=d0b5b53a-cb2a-44b0-86e1-6dfa67e3f496)

Attempted: ycmd

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24/lib  /nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24/bin
patching script interpreter paths in /nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24
/nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24/lib/ycmd/third_party/python-future/check_rst.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24/lib/ycmd/third_party/parso/deploy-master.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash"
/nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24/lib/ycmd/third_party/jedi/travis_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash"
/nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24/lib/ycmd/third_party/jedi/deploy-master.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash"
/nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24/lib/ycmd/third_party/bottle/docs/_locale/update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash"
/nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24/lib/ycmd/third_party/bottle/test/travis_setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24...
/nix/store/0q80f5s949xq530y6klirqki92nhhkkk-ycmd-2018-07-24
```
