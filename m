From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keras: fix build by updating expected dependencies.
Date: Mon, 03 Sep 2018 18:26:16 +0000
Message-ID: <45992.c418173595@nixpkgs.nixlore.dev>
In-Reply-To: <45992@nixpkgs.nixlore.dev>
References: <45992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45992#issuecomment-418173595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45992&attempt_id=de99d55e-6e08-41f8-a132-079fbf953e31)

Attempted: python3.pkgs.Keras

Partial log (click to expand)
```
Installing collected packages: Keras
Successfully installed Keras-2.2.2
/build/Keras-2.2.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6sn75icdwmr3mkm24vkvap3r1n12jxmg-python3.6-Keras-2.2.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6sn75icdwmr3mkm24vkvap3r1n12jxmg-python3.6-Keras-2.2.2/lib
patching script interpreter paths in /nix/store/6sn75icdwmr3mkm24vkvap3r1n12jxmg-python3.6-Keras-2.2.2
checking for references to /build in /nix/store/6sn75icdwmr3mkm24vkvap3r1n12jxmg-python3.6-Keras-2.2.2...
/nix/store/6sn75icdwmr3mkm24vkvap3r1n12jxmg-python3.6-Keras-2.2.2
```
