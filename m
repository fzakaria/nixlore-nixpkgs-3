From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: init at 2018-02-09
Date: Wed, 14 Mar 2018 19:58:48 +0000
Message-ID: <37016.c373154985@nixpkgs.nixlore.dev>
In-Reply-To: <37016@nixpkgs.nixlore.dev>
References: <37016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37016#issuecomment-373154985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37016&attempt_id=ab113041-216c-4742-b734-20b193c3e177)

Attempted: gllvm

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/vgycjiwyysb68pybjlsjhhvsilxi29va-gllvm-2018-02-09
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/vgycjiwyysb68pybjlsjhhvsilxi29va-gllvm-2018-02-09
/nix/store/vgycjiwyysb68pybjlsjhhvsilxi29va-gllvm-2018-02-09/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -x"
checking for references to /build in /nix/store/vgycjiwyysb68pybjlsjhhvsilxi29va-gllvm-2018-02-09...
/nix/store/jpay25kckm4fz7wcq3f1pp4xb654jbbg-gllvm-2018-02-09-bin
```
