From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-hs: fix build
Date: Sat, 25 Aug 2018 21:10:33 +0000
Message-ID: <45633.c415996774@nixpkgs.nixlore.dev>
In-Reply-To: <45633@nixpkgs.nixlore.dev>
References: <45633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45633#issuecomment-415996774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45633&attempt_id=dcb3c189-af5b-4ac2-a658-44b5da4f11b4)

Attempted: haskellPackages.hunspell-hs

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w925axk95m302hkl857zxgpgiavsw4km-hunspell-hs-0.1.0.0/lib
patching script interpreter paths in /nix/store/w925axk95m302hkl857zxgpgiavsw4km-hunspell-hs-0.1.0.0
checking for references to /build in /nix/store/w925axk95m302hkl857zxgpgiavsw4km-hunspell-hs-0.1.0.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/l69y7fjlx74kp4r518khv0x3i09762xq-hunspell-hs-0.1.0.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l69y7fjlx74kp4r518khv0x3i09762xq-hunspell-hs-0.1.0.0-doc
checking for references to /build in /nix/store/l69y7fjlx74kp4r518khv0x3i09762xq-hunspell-hs-0.1.0.0-doc...
/nix/store/w925axk95m302hkl857zxgpgiavsw4km-hunspell-hs-0.1.0.0
```
