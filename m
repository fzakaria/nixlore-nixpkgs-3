From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc861: 8.6.1-alpha2 -> 8.6.1-beta1
Date: Sat, 11 Aug 2018 08:53:55 +0000
Message-ID: <44891.c412261688@nixpkgs.nixlore.dev>
In-Reply-To: <44891@nixpkgs.nixlore.dev>
References: <44891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44891#issuecomment-412261688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44891&attempt_id=f84a8d0c-9aa2-4a75-977e-3ec3773ceb9c)

Attempted: haskell.compiler.ghc861

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/x20f59zac00k3gqsyc5qv98fcskkmhq2-ghc-8.6.0.20180810-doc
/nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x20f59zac00k3gqsyc5qv98fcskkmhq2-ghc-8.6.0.20180810-doc
/nix/store/x20f59zac00k3gqsyc5qv98fcskkmhq2-ghc-8.6.0.20180810-doc/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x20f59zac00k3gqsyc5qv98fcskkmhq2-ghc-8.6.0.20180810-doc...
/nix/store/347pv3fmdck9lzr02qddmqgfawq2a89b-ghc-8.6.0.20180810
```
