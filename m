From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.3a -> 2.2.4
Date: Fri, 17 Aug 2018 12:45:22 +0000
Message-ID: <45253.c413854030@nixpkgs.nixlore.dev>
In-Reply-To: <45253@nixpkgs.nixlore.dev>
References: <45253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45253#issuecomment-413854030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45253&attempt_id=0fce3b1a-317b-4e51-b4f4-d996cc1136e5)

Attempted: discount

Partial log (click to expand)
```
/private/tmp/nix-build-discount-2.2.4.drv-0/discount-2.2.4/config.md /nix/store/1qbkq03mwl3hnxcakwn8cxx474kii0ks-discount-2.2.4/include
/nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -s -m 755 markdown /nix/store/1qbkq03mwl3hnxcakwn8cxx474kii0ks-discount-2.2.4/bin
./librarian.sh install libmarkdown VERSION /nix/store/1qbkq03mwl3hnxcakwn8cxx474kii0ks-discount-2.2.4/lib
/nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -m 444 mkdio.h /nix/store/1qbkq03mwl3hnxcakwn8cxx474kii0ks-discount-2.2.4/include
#/nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -m 444 libmarkdown.pc
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1qbkq03mwl3hnxcakwn8cxx474kii0ks-discount-2.2.4/lib  /nix/store/1qbkq03mwl3hnxcakwn8cxx474kii0ks-discount-2.2.4/bin
patching script interpreter paths in /nix/store/1qbkq03mwl3hnxcakwn8cxx474kii0ks-discount-2.2.4
/nix/store/1qbkq03mwl3hnxcakwn8cxx474kii0ks-discount-2.2.4
```
