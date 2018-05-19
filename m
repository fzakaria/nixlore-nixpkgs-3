From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Sat, 19 May 2018 05:29:41 +0000
Message-ID: <40470.c390380805@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-390380805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40470&attempt_id=6fa7ca0d-cf8b-455f-bf68-c41db392767a)

Attempted: libnl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1zx706hivamg2p79430n29rjj1dm3kz9-libnl-3.4.0-man
checking for references to /build in /nix/store/1zx706hivamg2p79430n29rjj1dm3kz9-libnl-3.4.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/7dssqjwm8kyw9zg8z9prpr2v6g42ivzk-libnl-3.4.0-py
shrinking /nix/store/7dssqjwm8kyw9zg8z9prpr2v6g42ivzk-libnl-3.4.0-py/lib/python2.7/site-packages/netlink/route/_capi.so
shrinking /nix/store/7dssqjwm8kyw9zg8z9prpr2v6g42ivzk-libnl-3.4.0-py/lib/python2.7/site-packages/netlink/genl/_capi.so
shrinking /nix/store/7dssqjwm8kyw9zg8z9prpr2v6g42ivzk-libnl-3.4.0-py/lib/python2.7/site-packages/netlink/_capi.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7dssqjwm8kyw9zg8z9prpr2v6g42ivzk-libnl-3.4.0-py/lib
patching script interpreter paths in /nix/store/7dssqjwm8kyw9zg8z9prpr2v6g42ivzk-libnl-3.4.0-py
checking for references to /build in /nix/store/7dssqjwm8kyw9zg8z9prpr2v6g42ivzk-libnl-3.4.0-py...
```
