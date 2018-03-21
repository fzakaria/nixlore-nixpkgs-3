From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xlsclients: 1.1.3 -> 1.1.4
Date: Wed, 21 Mar 2018 16:34:20 +0000
Message-ID: <37581.c375008255@nixpkgs.nixlore.dev>
In-Reply-To: <37581@nixpkgs.nixlore.dev>
References: <37581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37581#issuecomment-375008255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37581&attempt_id=0dfd07f6-1c6d-4e55-890a-60f1c71c14a4)

Attempted: xorg.xlsclients

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-xlsclients-1.1.4.drv-0/xlsclients-1.1.4'
make[1]: Leaving directory '/private/tmp/nix-build-xlsclients-1.1.4.drv-0/xlsclients-1.1.4'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/qzm75a73n81abx83dkh7skyxn4gpqajk-xlsclients-1.1.4/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qzm75a73n81abx83dkh7skyxn4gpqajk-xlsclients-1.1.4/bin
patching script interpreter paths in /nix/store/qzm75a73n81abx83dkh7skyxn4gpqajk-xlsclients-1.1.4
/nix/store/qzm75a73n81abx83dkh7skyxn4gpqajk-xlsclients-1.1.4
```
