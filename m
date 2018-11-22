From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: 0.6.1 -> 0.6.2
Date: Thu, 22 Nov 2018 18:32:16 +0000
Message-ID: <50530.c441100756@nixpkgs.nixlore.dev>
In-Reply-To: <50530@nixpkgs.nixlore.dev>
References: <50530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50530#issuecomment-441100756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50530&attempt_id=7b181121-805f-4004-a0a0-d809b0b1da67)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2/libexec/c-lightning/lightning_hsmd
shrinking /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2/libexec/c-lightning/lightning_gossipd
shrinking /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2/bin/lightning-cli
shrinking /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2/bin/lightningd
gzipping man pages under /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2/libexec  /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2/bin
patching script interpreter paths in /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2
checking for references to /build in /nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2...
/nix/store/s7471bagl4kbfy233cygg0dmpb8ka9xz-clightning-0.6.2
```
