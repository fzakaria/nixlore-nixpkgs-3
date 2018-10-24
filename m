From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.augeas: 1.0.2 -> 1.0.3
Date: Wed, 24 Oct 2018 16:59:34 +0000
Message-ID: <49047.c432741880@nixpkgs.nixlore.dev>
In-Reply-To: <49047@nixpkgs.nixlore.dev>
References: <49047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49047#issuecomment-432741880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49047&attempt_id=303753ea-02f4-433c-a747-a22671a9661f)

Attempted: python36Packages.augeas

Partial log (click to expand)
```
Requirement already satisfied: cffi>=1.0.0 in /nix/store/qdgzqbwjp926yf8hkv7pdrl6p1ds39dr-python3.6-cffi-1.11.5/lib/python3.6/site-packages (from python-augeas==1.0.3) (1.11.5)
Requirement already satisfied: pycparser in /nix/store/2gwhdxbcic1qdplkshh8z542zp1c4fng-python3.6-pycparser-2.18/lib/python3.6/site-packages (from cffi>=1.0.0->python-augeas==1.0.3) (2.18)
Installing collected packages: python-augeas
Successfully installed python-augeas-1.0.3
/private/tmp/nix-build-python3.6-augeas-1.0.3.drv-0/source
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/crx35xmmcji7wiag90cbyyd3dslbrqh6-python3.6-augeas-1.0.3/lib
patching script interpreter paths in /nix/store/crx35xmmcji7wiag90cbyyd3dslbrqh6-python3.6-augeas-1.0.3
/nix/store/crx35xmmcji7wiag90cbyyd3dslbrqh6-python3.6-augeas-1.0.3
```
