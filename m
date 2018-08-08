From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysrim: init at 0.5.8
Date: Wed, 08 Aug 2018 21:07:13 +0000
Message-ID: <44756.c411552581@nixpkgs.nixlore.dev>
In-Reply-To: <44756@nixpkgs.nixlore.dev>
References: <44756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44756#issuecomment-411552581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44756&attempt_id=ecd82527-da13-4940-8d82-6c5366493124)

Attempted: python2.pkgs.pysrim, python3.pkgs.pysrim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/90dphw34r4k0j8hdifrhj4gqsq4d7pw1-python2.7-pysrim-0.5.8/lib
patching script interpreter paths in /nix/store/90dphw34r4k0j8hdifrhj4gqsq4d7pw1-python2.7-pysrim-0.5.8
Successfully installed pysrim-0.5.8
/private/tmp/nix-build-python3.6-pysrim-0.5.8.drv-0/pysrim-0.5.8
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/asykibvji0f6z1hh4h00f00nn5qdsxxa-python3.6-pysrim-0.5.8/lib
patching script interpreter paths in /nix/store/asykibvji0f6z1hh4h00f00nn5qdsxxa-python3.6-pysrim-0.5.8
/nix/store/90dphw34r4k0j8hdifrhj4gqsq4d7pw1-python2.7-pysrim-0.5.8
/nix/store/asykibvji0f6z1hh4h00f00nn5qdsxxa-python3.6-pysrim-0.5.8
```
