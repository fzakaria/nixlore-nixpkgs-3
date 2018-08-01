From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon: init at 1.0.7
Date: Wed, 01 Aug 2018 13:43:22 +0000
Message-ID: <44269.c409579136@nixpkgs.nixlore.dev>
In-Reply-To: <44269@nixpkgs.nixlore.dev>
References: <44269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44269#issuecomment-409579136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44269&attempt_id=28f5565d-9778-4fc1-b4ca-e52128c7d74b)

Attempted: photon

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/177l6bj99qk8k5980fc5xrj4n76xqzg9-photon-1.0.7
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/177l6bj99qk8k5980fc5xrj4n76xqzg9-photon-1.0.7/bin
patching script interpreter paths in /nix/store/177l6bj99qk8k5980fc5xrj4n76xqzg9-photon-1.0.7
checking for references to /build in /nix/store/177l6bj99qk8k5980fc5xrj4n76xqzg9-photon-1.0.7...
/nix/store/177l6bj99qk8k5980fc5xrj4n76xqzg9-photon-1.0.7
```
