From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.6.4 -> 1.7.0
Date: Tue, 24 Apr 2018 18:41:29 +0000
Message-ID: <39415.c384037836@nixpkgs.nixlore.dev>
In-Reply-To: <39415@nixpkgs.nixlore.dev>
References: <39415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39415#issuecomment-384037836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39415&attempt_id=589df4d5-0902-4917-a2f4-1206daf87602)

Attempted: coqPackages.ssreflect

Partial log (click to expand)
```
INSTALL ssrmatching.glob /nix/store/swmkz18sbflsbm9682rl16hfqy1cir9a-coq8.7-ssreflect-1.7.0/lib/coq/8.7/user-contrib/mathcomp/ssreflect/
/nix/store/swmkz18sbflsbm9682rl16hfqy1cir9a-coq8.7-ssreflect-1.7.0
make[1]: Entering directory '/build/math-comp-mathcomp-1.7.0/mathcomp/ssreflect'
make[1]: Leaving directory '/build/math-comp-mathcomp-1.7.0/mathcomp/ssreflect'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/swmkz18sbflsbm9682rl16hfqy1cir9a-coq8.7-ssreflect-1.7.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/swmkz18sbflsbm9682rl16hfqy1cir9a-coq8.7-ssreflect-1.7.0/lib
patching script interpreter paths in /nix/store/swmkz18sbflsbm9682rl16hfqy1cir9a-coq8.7-ssreflect-1.7.0
checking for references to /build in /nix/store/swmkz18sbflsbm9682rl16hfqy1cir9a-coq8.7-ssreflect-1.7.0...
```
