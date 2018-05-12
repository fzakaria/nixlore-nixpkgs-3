From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bitstring: 2.1.1 -> 3.0.0
Date: Sat, 12 May 2018 22:37:54 +0000
Message-ID: <40034.c388588187@nixpkgs.nixlore.dev>
In-Reply-To: <40034@nixpkgs.nixlore.dev>
References: <40034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40034#issuecomment-388588187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40034&attempt_id=e758ecd7-cdab-479f-a301-7d44fce6ba29)

Attempted: libbap, python27Packages.bap, python36Packages.bap

Partial log (click to expand)
```
shrinking /nix/store/43fmbk0dp4p8wfzz9y5m7sfvqllqji8p-ocurl-0.8.0/lib/ocaml/4.06.1/site-lib/curl/curl.cmxs
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/43fmbk0dp4p8wfzz9y5m7sfvqllqji8p-ocurl-0.8.0/lib
patching script interpreter paths in /nix/store/43fmbk0dp4p8wfzz9y5m7sfvqllqji8p-ocurl-0.8.0
checking for references to /build in /nix/store/43fmbk0dp4p8wfzz9y5m7sfvqllqji8p-ocurl-0.8.0...
cannot build derivation '/nix/store/zhz0z7q2dpbqwba3h78ybnmqsjhp1zgx-ocaml-bap-1.4.0.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/qwn97sb63ndhqbravhkiib484yl4b8qd-libbap-master-2018-03-01.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kk52b7z78ck5dz2f15irdbnwbhc73jmz-python2.7-bap-1.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/acfiq6lxrsm2kkv1xfy964dvpah3rz2k-python3.6-bap-1.3.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/acfiq6lxrsm2kkv1xfy964dvpah3rz2k-python3.6-bap-1.3.1.drv', '/nix/store/kk52b7z78ck5dz2f15irdbnwbhc73jmz-python2.7-bap-1.3.1.drv', '/nix/store/qwn97sb63ndhqbravhkiib484yl4b8qd-libbap-master-2018-03-01.drv' failed
```
