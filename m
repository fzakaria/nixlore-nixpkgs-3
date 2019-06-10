From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.insert-ordered-containers: fix build
Date: Mon, 10 Jun 2019 03:12:23 +0000
Message-ID: <62903.c500277966@nixpkgs.nixlore.dev>
In-Reply-To: <62903@nixpkgs.nixlore.dev>
References: <62903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62903#issuecomment-500277966
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested on my customized nixos-unstable (168d1031af4916354491a1b1dd103258cfd26c0e) but I get this :
```
unpacking source archive /nix/store/jrvhviygv1is89b7icqpsbbdf906acp3-jsprim-1.4.1.tgz
applying patch /nix/store/wwrwknavn8zmss326gq4hf4wxdgijwpj-insert-ordered-containers-fix-test.patch
patching file insert-ordered-containers.cabal
Hunk #1 FAILED at 21.
Hunk #2 FAILED at 70.
2 out of 2 hunks FAILED -- saving rejects to file insert-ordered-containers.cabal.rej
unpacking source archive /nix/store/ybi9kzivaj2f7n677ijm4nn45w275658-left-pad-1.3.0.tgz
note: keeping build directory '/tmp/nix-build-insert-ordered-containers-0.2.2.drv-1'
```
should I upgrade to master, add 8.6.4 to the patch ?
