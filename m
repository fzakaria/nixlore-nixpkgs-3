From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.6 -> 4.9.7
Date: Wed, 30 May 2018 00:03:14 +0000
Message-ID: <41236.c392987678@nixpkgs.nixlore.dev>
In-Reply-To: <41236@nixpkgs.nixlore.dev>
References: <41236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41236#issuecomment-392987678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41236&attempt_id=4a840187-eec2-4e1a-a7c1-8079ab04ce76)

Attempted: uftp

Partial log (click to expand)
```
clang  -g -Wall -DHAS_GETIFADDRS   -o uftp_keymgt uftp_keymgt.o uftp_common.o encrypt_openssl.o -lc -lm -lcrypto
installing
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/icydck0h8413ydri0ms8205hkamr276m-uftp-4.9.7/bin
patching script interpreter paths in /nix/store/icydck0h8413ydri0ms8205hkamr276m-uftp-4.9.7
gzipping man pages under /nix/store/9rr5pnbxyb1kqrl995g1rggd4w5px7ds-uftp-4.9.7-man/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9rr5pnbxyb1kqrl995g1rggd4w5px7ds-uftp-4.9.7-man
/nix/store/icydck0h8413ydri0ms8205hkamr276m-uftp-4.9.7
```
