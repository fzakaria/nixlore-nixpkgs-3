From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.bignums: make it available for Coq 8.8
Date: Tue, 27 Mar 2018 16:55:14 +0000
Message-ID: <37919.c376597556@nixpkgs.nixlore.dev>
In-Reply-To: <37919@nixpkgs.nixlore.dev>
References: <37919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37919#issuecomment-376597556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37919&attempt_id=89c40d46-88f4-4327-9e35-702885efe8f9)

Attempted: coqPackages_8_6.bignums, coqPackages_8_7.bignums, coqPackages_8_8.bignums

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g9hjq6h36rf6k8mi1c3v156sa4pvs4y5-coq8.8-bignums
shrinking /nix/store/g9hjq6h36rf6k8mi1c3v156sa4pvs4y5-coq8.8-bignums/lib/coq/8.8/user-contrib/Bignums/bignums_syntax_plugin.cmxs
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9hjq6h36rf6k8mi1c3v156sa4pvs4y5-coq8.8-bignums/lib
patching script interpreter paths in /nix/store/g9hjq6h36rf6k8mi1c3v156sa4pvs4y5-coq8.8-bignums
checking for references to /tmp/nix-build-coq8.8-bignums.drv-0 in /nix/store/g9hjq6h36rf6k8mi1c3v156sa4pvs4y5-coq8.8-bignums...
/nix/store/k1gpg83s856lj32sqzhdgziw5fxmywm6-coq8.6-bignums
/nix/store/3xwdkjdvspfrwn3iar09d3qqq2cgcyyl-coq8.7-bignums
/nix/store/g9hjq6h36rf6k8mi1c3v156sa4pvs4y5-coq8.8-bignums
```
