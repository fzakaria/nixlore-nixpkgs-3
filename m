From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ne: 3.0.1 -> 3.1.1
Date: Wed, 06 Jun 2018 07:12:49 +0000
Message-ID: <41536.c394965025@nixpkgs.nixlore.dev>
In-Reply-To: <41536@nixpkgs.nixlore.dev>
References: <41536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41536#issuecomment-394965025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41536&attempt_id=4cb18b68-0b9b-48e4-914d-a9412a242a30)

Attempted: ne

Partial log (click to expand)
```
          ^
../src/spvw_sigsegv.d:82:5: note: here
     default:
     ^~~~~~~
make: *** [Makefile:1374: spvw.o] Error 1
builder for '/nix/store/72wyf6r6vp4vbkm5hrpw7zigkpw7zyvx-clisp-2.49.drv' failed with exit code 2
cannot build derivation '/nix/store/araah9qlw7kqdziqx2bvccya7i5h1b9r-texlive-xindy.bin-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pnnqq7xcd44s2vrmpyl2di305rwrgsgl-texlive-combined-medium-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l6jh4bb1wyhcxyjf4hbnljdnvaj677ny-ne-3.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/l6jh4bb1wyhcxyjf4hbnljdnvaj677ny-ne-3.1.1.drv' failed
```
