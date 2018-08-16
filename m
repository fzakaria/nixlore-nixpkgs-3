From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.2 -> 3.2.1
Date: Thu, 16 Aug 2018 20:37:53 +0000
Message-ID: <45150.c413676997@nixpkgs.nixlore.dev>
In-Reply-To: <45150@nixpkgs.nixlore.dev>
References: <45150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45150#issuecomment-413676997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45150&attempt_id=6e6bed75-ee79-4522-bfa8-8d29d452efbd)

Attempted: shairport-sync

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wanahhfcning1q2b2cy441szny7bjgc-shairport-sync-3.2.1
shrinking /nix/store/0wanahhfcning1q2b2cy441szny7bjgc-shairport-sync-3.2.1/bin/shairport-sync
gzipping man pages under /nix/store/0wanahhfcning1q2b2cy441szny7bjgc-shairport-sync-3.2.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wanahhfcning1q2b2cy441szny7bjgc-shairport-sync-3.2.1/bin
patching script interpreter paths in /nix/store/0wanahhfcning1q2b2cy441szny7bjgc-shairport-sync-3.2.1
checking for references to /build in /nix/store/0wanahhfcning1q2b2cy441szny7bjgc-shairport-sync-3.2.1...
/nix/store/0wanahhfcning1q2b2cy441szny7bjgc-shairport-sync-3.2.1
```
