From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.singledispatch: move expression
Date: Wed, 08 Aug 2018 20:44:31 +0000
Message-ID: <44654.c411545996@nixpkgs.nixlore.dev>
In-Reply-To: <44654@nixpkgs.nixlore.dev>
References: <44654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44654#issuecomment-411545996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44654&attempt_id=6c422b63-3d1c-41ef-8716-96ba51f09d3e)

Attempted: python2.pkgs.singledispatch, python3.pkgs.singledispatch

Partial log (click to expand)
```
Requirement already satisfied: six in /nix/store/rz8dsbls2k99wb5b6mdg2vsjfwv34inw-python3.6-six-1.11.0/lib/python3.6/site-packages (from singledispatch==3.4.0.3) (1.11.0)
Installing collected packages: singledispatch
Successfully installed singledispatch-3.4.0.3
/private/tmp/nix-build-python3.6-singledispatch-3.4.0.3.drv-0/singledispatch-3.4.0.3
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dr2s4j7wy3y13x66bpc4phlgkc5izg7q-python3.6-singledispatch-3.4.0.3/lib
patching script interpreter paths in /nix/store/dr2s4j7wy3y13x66bpc4phlgkc5izg7q-python3.6-singledispatch-3.4.0.3
/nix/store/l6icnmigwk1bwwmc5vrzya5r6cjrazmw-python2.7-singledispatch-3.4.0.3
/nix/store/dr2s4j7wy3y13x66bpc4phlgkc5izg7q-python3.6-singledispatch-3.4.0.3
```
