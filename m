From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyowm: fix python3 build
Date: Tue, 11 Sep 2018 22:09:02 +0000
Message-ID: <46549.c420442793@nixpkgs.nixlore.dev>
In-Reply-To: <46549@nixpkgs.nixlore.dev>
References: <46549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46549#issuecomment-420442793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46549&attempt_id=ace0e793-ce0d-4fc2-86ff-94a309d9458e)

Attempted: python36Packages.pyowm, python27Packages.pyowm

Partial log (click to expand)
```
Successfully installed pyowm-2.9.0
/build/pyowm-2.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c56wb0n0q4w42m5bw07iza205yrmvmxa-python3.6-pyowm-2.9.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c56wb0n0q4w42m5bw07iza205yrmvmxa-python3.6-pyowm-2.9.0/lib
patching script interpreter paths in /nix/store/c56wb0n0q4w42m5bw07iza205yrmvmxa-python3.6-pyowm-2.9.0
checking for references to /build in /nix/store/c56wb0n0q4w42m5bw07iza205yrmvmxa-python3.6-pyowm-2.9.0...
/nix/store/c56wb0n0q4w42m5bw07iza205yrmvmxa-python3.6-pyowm-2.9.0
/nix/store/j1k9ckf9zh4f4qp0qwmpghaf382iz64x-python2.7-pyowm-2.9.0
```
