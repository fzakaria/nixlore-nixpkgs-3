From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stfl: 0.22 -> 0.24
Date: Wed, 28 Feb 2018 04:25:37 +0000
Message-ID: <36035.c369117583@nixpkgs.nixlore.dev>
In-Reply-To: <36035@nixpkgs.nixlore.dev>
References: <36035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36035#issuecomment-369117583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36035&attempt_id=06790832-3b9a-497e-8adc-dd38aebe7012)

Partial log (click to expand)
```
install -m 644 libstfl.so.0.24 /nix/store/9xdm9pfw8ckr8n58f2n2pz7vpz54wj72-stfl-0.24""/lib
ln -fs libstfl.so.0.24 /nix/store/9xdm9pfw8ckr8n58f2n2pz7vpz54wj72-stfl-0.24""/lib/libstfl.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9xdm9pfw8ckr8n58f2n2pz7vpz54wj72-stfl-0.24
shrinking /nix/store/9xdm9pfw8ckr8n58f2n2pz7vpz54wj72-stfl-0.24/lib/libstfl.so.0.24
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9xdm9pfw8ckr8n58f2n2pz7vpz54wj72-stfl-0.24/lib 
patching script interpreter paths in /nix/store/9xdm9pfw8ckr8n58f2n2pz7vpz54wj72-stfl-0.24
checking for references to /tmp/nix-build-stfl-0.24.drv-0 in /nix/store/9xdm9pfw8ckr8n58f2n2pz7vpz54wj72-stfl-0.24...
/nix/store/9xdm9pfw8ckr8n58f2n2pz7vpz54wj72-stfl-0.24
```
