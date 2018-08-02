From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Thu, 02 Aug 2018 21:11:00 +0000
Message-ID: <44308.c410069178@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-410069178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=a3e1fa72-31fb-42c5-9f2a-f6e8f2ce1746)

Attempted: libtasn1, llvm, lzip

Partial log (click to expand)
```
checking for references to /build in /nix/store/5knihas45a4v37wgpclbi48skmxx55bb-llvm-5.0.2-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/16nkzk9g07z513hjz95l13cd4fvn1ccl-llvm-5.0.2-lib
shrinking /nix/store/16nkzk9g07z513hjz95l13cd4fvn1ccl-llvm-5.0.2-lib/lib/libLLVM-5.0.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/16nkzk9g07z513hjz95l13cd4fvn1ccl-llvm-5.0.2-lib/lib
patching script interpreter paths in /nix/store/16nkzk9g07z513hjz95l13cd4fvn1ccl-llvm-5.0.2-lib
checking for references to /build in /nix/store/16nkzk9g07z513hjz95l13cd4fvn1ccl-llvm-5.0.2-lib...
/nix/store/99jf5qs69pm3ba8jz8hy8lqkvvcx1lzb-libtasn1-4.13
/nix/store/gk0gssv1xhyl2r56p9qy49vl3axwcmqm-llvm-5.0.2
/nix/store/03xb5g4bnbprjy7xzw0lxabxj86rxrz8-lzip-1.20
```
