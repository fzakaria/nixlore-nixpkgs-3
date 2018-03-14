From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.5.0 -> 0.6.1
Date: Wed, 14 Mar 2018 23:34:19 +0000
Message-ID: <37041.c373209863@nixpkgs.nixlore.dev>
In-Reply-To: <37041@nixpkgs.nixlore.dev>
References: <37041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37041#issuecomment-373209863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37041&attempt_id=e36da1fd-6334-480e-8e32-db99d2eb999d)

Attempted: dehydrated

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hlvhqsnpxlghhbzrbq8gcnf4q3zy4j8r-dehydrated-0.6.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlvhqsnpxlghhbzrbq8gcnf4q3zy4j8r-dehydrated-0.6.1/bin
patching script interpreter paths in /nix/store/hlvhqsnpxlghhbzrbq8gcnf4q3zy4j8r-dehydrated-0.6.1
/nix/store/hlvhqsnpxlghhbzrbq8gcnf4q3zy4j8r-dehydrated-0.6.1/bin/.dehydrated-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/hlvhqsnpxlghhbzrbq8gcnf4q3zy4j8r-dehydrated-0.6.1...
/nix/store/hlvhqsnpxlghhbzrbq8gcnf4q3zy4j8r-dehydrated-0.6.1
```
