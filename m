From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.0.1 -> 6.1.0
Date: Thu, 15 Mar 2018 08:43:18 +0000
Message-ID: <37080.c373301548@nixpkgs.nixlore.dev>
In-Reply-To: <37080@nixpkgs.nixlore.dev>
References: <37080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37080#issuecomment-373301548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37080&attempt_id=d4730838-b79f-40f1-aa34-c3b596d8d3b4)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ickmny515qqyy2w740ps352wg3w7pf59-pmd-6.1.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ickmny515qqyy2w740ps352wg3w7pf59-pmd-6.1.0/lib  /nix/store/ickmny515qqyy2w740ps352wg3w7pf59-pmd-6.1.0/bin
patching script interpreter paths in /nix/store/ickmny515qqyy2w740ps352wg3w7pf59-pmd-6.1.0
/nix/store/ickmny515qqyy2w740ps352wg3w7pf59-pmd-6.1.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/ickmny515qqyy2w740ps352wg3w7pf59-pmd-6.1.0...
/nix/store/ickmny515qqyy2w740ps352wg3w7pf59-pmd-6.1.0
```
