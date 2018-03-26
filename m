From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 15:50:43 +0000
Message-ID: <37869.c376215060@nixpkgs.nixlore.dev>
In-Reply-To: <37869@nixpkgs.nixlore.dev>
References: <37869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37869#issuecomment-376215060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37869&attempt_id=0053f11c-c15a-42f7-b8de-c4fa14678962)

Attempted: haskell.compiler.ghc822, haskell.compiler.ghc841

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/1276awbma8yfjawl1506s1vw6q5658z0-ghc-8.4.1-doc
/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1276awbma8yfjawl1506s1vw6q5658z0-ghc-8.4.1-doc
/nix/store/1276awbma8yfjawl1506s1vw6q5658z0-ghc-8.4.1-doc/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-ghc-8.4.1.drv-0 in /nix/store/1276awbma8yfjawl1506s1vw6q5658z0-ghc-8.4.1-doc...
/nix/store/8287ydpsag7axrixqy5pj4fnsxlv00d6-ghc-8.2.2
/nix/store/w621610zpa0db151lradnnkp0avcbi7z-ghc-8.4.1
```
