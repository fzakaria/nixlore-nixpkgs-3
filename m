From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 2.1.8 -> 2.1.9
Date: Thu, 26 Apr 2018 06:25:56 +0000
Message-ID: <39525.c384527538@nixpkgs.nixlore.dev>
In-Reply-To: <39525@nixpkgs.nixlore.dev>
References: <39525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39525#issuecomment-384527538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39525&attempt_id=ec873188-564a-4192-9df9-72ef4fe1fdea)

Attempted: radicale

Partial log (click to expand)
```
Requirement already satisfied: six>=1.5 in /nix/store/4lly6wh5li3s6q2rkk8zx2w1nm8q1pkm-python3.6-six-1.11.0/lib/python3.6/site-packages (from python-dateutil==2.6.1->Radicale==2.1.9)
Installing collected packages: Radicale
Successfully installed Radicale-2.1.9
/private/tmp/nix-build-radicale-2.1.9.drv-0/source
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hjcyms1nnfic69xf7fwi16z3bwi3pk9v-radicale-2.1.9/lib  /nix/store/hjcyms1nnfic69xf7fwi16z3bwi3pk9v-radicale-2.1.9/bin
patching script interpreter paths in /nix/store/hjcyms1nnfic69xf7fwi16z3bwi3pk9v-radicale-2.1.9
wrapping `/nix/store/hjcyms1nnfic69xf7fwi16z3bwi3pk9v-radicale-2.1.9/bin/radicale'...
/nix/store/hjcyms1nnfic69xf7fwi16z3bwi3pk9v-radicale-2.1.9
```
