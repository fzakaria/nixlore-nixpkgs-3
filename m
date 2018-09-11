From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyowm: fix python3 build
Date: Tue, 11 Sep 2018 23:12:12 +0000
Message-ID: <46549.c420456890@nixpkgs.nixlore.dev>
In-Reply-To: <46549@nixpkgs.nixlore.dev>
References: <46549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46549#issuecomment-420456890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46549&attempt_id=da1c292f-4087-4938-96c0-647c4a01033d)

Attempted: python36Packages.pyowm, python27Packages.pyowm

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxwfp7ix06fxkl0210nk33c8wyk35lpy-python2.7-pyowm-2.9.0/lib
Successfully installed pyowm-2.9.0
patching script interpreter paths in /nix/store/pxwfp7ix06fxkl0210nk33c8wyk35lpy-python2.7-pyowm-2.9.0
/private/tmp/nix-build-python3.6-pyowm-2.9.0.drv-0/pyowm-2.9.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hznwl1pn676z5k0w8dhaa905gjsl2m4q-python3.6-pyowm-2.9.0/lib
patching script interpreter paths in /nix/store/hznwl1pn676z5k0w8dhaa905gjsl2m4q-python3.6-pyowm-2.9.0
```
