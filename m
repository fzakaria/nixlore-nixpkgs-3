From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docrep: init at 0.2.3
Date: Wed, 08 Aug 2018 08:32:07 +0000
Message-ID: <44665.c411329889@nixpkgs.nixlore.dev>
In-Reply-To: <44665@nixpkgs.nixlore.dev>
References: <44665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44665#issuecomment-411329889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44665&attempt_id=085ba5b9-97a6-4680-a788-d3056cdc4a0c)

Attempted: python3.pkgs.docrep

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.docrepp

Partial log (click to expand)
```
Installing collected packages: docrep
Successfully installed docrep-0.2.3
/build/docrep-0.2.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/67gsv6vkg2x0m07589h4hqh9pmh0amki-python3.6-docrep-0.2.3
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/67gsv6vkg2x0m07589h4hqh9pmh0amki-python3.6-docrep-0.2.3/lib
patching script interpreter paths in /nix/store/67gsv6vkg2x0m07589h4hqh9pmh0amki-python3.6-docrep-0.2.3
checking for references to /build in /nix/store/67gsv6vkg2x0m07589h4hqh9pmh0amki-python3.6-docrep-0.2.3...
/nix/store/67gsv6vkg2x0m07589h4hqh9pmh0amki-python3.6-docrep-0.2.3
```
