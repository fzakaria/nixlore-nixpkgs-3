From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.stripe: 2.6.0 -> 2.10.1
Date: Sun, 18 Nov 2018 20:12:55 +0000
Message-ID: <50602.c439721975@nixpkgs.nixlore.dev>
In-Reply-To: <50602@nixpkgs.nixlore.dev>
References: <50602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50602#issuecomment-439721975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50602&attempt_id=244a47e0-1073-46ec-92eb-22fbc6e9af3e)

Attempted: python27Packages.stripe

Partial log (click to expand)
```
Installing collected packages: stripe
Successfully installed stripe-2.10.1
/build/stripe-2.10.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zim22gmzyy85vcnc4qagq696bin6jq75-python2.7-stripe-2.10.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zim22gmzyy85vcnc4qagq696bin6jq75-python2.7-stripe-2.10.1/lib
patching script interpreter paths in /nix/store/zim22gmzyy85vcnc4qagq696bin6jq75-python2.7-stripe-2.10.1
checking for references to /build in /nix/store/zim22gmzyy85vcnc4qagq696bin6jq75-python2.7-stripe-2.10.1...
/nix/store/zim22gmzyy85vcnc4qagq696bin6jq75-python2.7-stripe-2.10.1
```
