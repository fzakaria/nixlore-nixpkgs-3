From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbep: init at 0.1.0
Date: Fri, 02 Mar 2018 09:27:50 +0000
Message-ID: <36182.c369868121@nixpkgs.nixlore.dev>
In-Reply-To: <36182@nixpkgs.nixlore.dev>
References: <36182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36182#issuecomment-369868121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36182&attempt_id=e2725bd7-51bc-4040-aec3-e685a3a6f623)

Partial log (click to expand)
```
shrinking /nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0/bin/rsbep_chopper
shrinking /nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0/bin/rsbep
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0/bin
patching script interpreter paths in /nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0
/nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0/bin/poorZFS.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/arcajcjh1j23pbdfcmdjl7l3dhaf4miw-python-2.7.14-env/bin/python"
/nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0/bin/freeze.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0/bin/melt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0...
/nix/store/bwvizpl2ygqyszlqmdjicvqbghp6n0p9-rsbep-0.1.0
```
