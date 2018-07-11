From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cysignals: 1.7.1 -> 1.7.2
Date: Wed, 11 Jul 2018 20:23:29 +0000
Message-ID: <43382.c404298162@nixpkgs.nixlore.dev>
In-Reply-To: <43382@nixpkgs.nixlore.dev>
References: <43382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43382#issuecomment-404298162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43382&attempt_id=7102c175-d98e-4f6f-90c9-2214ab054bd0)

Attempted: python36Packages.cysignals, python27Packages.cysignals

Partial log (click to expand)
```
Installing collected packages: cysignals
Successfully installed cysignals-1.7.2
/private/tmp/nix-build-python3.6-cysignals-1.7.2.drv-0/cysignals-1.7.2
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzscjlckn2256hpvwp8fjj8j3csgrsfz-python3.6-cysignals-1.7.2/lib  /nix/store/yzscjlckn2256hpvwp8fjj8j3csgrsfz-python3.6-cysignals-1.7.2/bin
patching script interpreter paths in /nix/store/yzscjlckn2256hpvwp8fjj8j3csgrsfz-python3.6-cysignals-1.7.2
wrapping `/nix/store/yzscjlckn2256hpvwp8fjj8j3csgrsfz-python3.6-cysignals-1.7.2/bin/cysignals-CSI'...
/nix/store/yzscjlckn2256hpvwp8fjj8j3csgrsfz-python3.6-cysignals-1.7.2
/nix/store/73vpzizs1lzwdpxsn50wnb52fks29vf8-python2.7-cysignals-1.7.2
```
