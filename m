From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscope: init at 1.4.1
Date: Thu, 12 Jul 2018 21:54:17 +0000
Message-ID: <43438.c404662867@nixpkgs.nixlore.dev>
In-Reply-To: <43438@nixpkgs.nixlore.dev>
References: <43438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43438#issuecomment-404662867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43438&attempt_id=91591deb-30a8-405c-9680-2a257797dc8e)

Attempted: xscope

Partial log (click to expand)
```
  /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c xscope '/nix/store/b9y92f058dlf00v2sxq2mz9ly28bfl5v-xscope-1.4.1/bin'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-xscope-1.4.1.drv-0/xscope-1.4.1'
make[1]: Leaving directory '/private/tmp/nix-build-xscope-1.4.1.drv-0/xscope-1.4.1'
post-installation fixup
gzipping man pages under /nix/store/b9y92f058dlf00v2sxq2mz9ly28bfl5v-xscope-1.4.1/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9y92f058dlf00v2sxq2mz9ly28bfl5v-xscope-1.4.1/bin
patching script interpreter paths in /nix/store/b9y92f058dlf00v2sxq2mz9ly28bfl5v-xscope-1.4.1
/nix/store/b9y92f058dlf00v2sxq2mz9ly28bfl5v-xscope-1.4.1
```
