From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgur-screenshot: 1.7.1 -> 1.7.4
Date: Tue, 27 Feb 2018 03:22:42 +0000
Message-ID: <35717.c368734413@nixpkgs.nixlore.dev>
In-Reply-To: <35717@nixpkgs.nixlore.dev>
References: <35717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35717#issuecomment-368734413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35717&attempt_id=47334071-48d1-49cc-994f-e6db9ab7447a)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l7g7zwgz3w2jks11051zv3kqnj2mfgni-imgur-screenshot-1.7.4
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7g7zwgz3w2jks11051zv3kqnj2mfgni-imgur-screenshot-1.7.4/bin
patching script interpreter paths in /nix/store/l7g7zwgz3w2jks11051zv3kqnj2mfgni-imgur-screenshot-1.7.4
/nix/store/l7g7zwgz3w2jks11051zv3kqnj2mfgni-imgur-screenshot-1.7.4/bin/.imgur-screenshot-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/l7g7zwgz3w2jks11051zv3kqnj2mfgni-imgur-screenshot-1.7.4...
/nix/store/l7g7zwgz3w2jks11051zv3kqnj2mfgni-imgur-screenshot-1.7.4
```
