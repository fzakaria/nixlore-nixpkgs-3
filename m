From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lr: 1.2 -> 1.3
Date: Wed, 11 Apr 2018 01:30:24 +0000
Message-ID: <38714.c380297532@nixpkgs.nixlore.dev>
In-Reply-To: <38714@nixpkgs.nixlore.dev>
References: <38714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38714#issuecomment-380297532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38714&attempt_id=b025d3ef-f849-4db0-9079-95f66d21e75f)

Attempted: lr

Partial log (click to expand)
```
install -m0644 _lr /nix/store/ls109sv311n7wqw85kbkqcdwrsqrlca9-lr-1.3/share/zsh/site-functions
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ls109sv311n7wqw85kbkqcdwrsqrlca9-lr-1.3
shrinking /nix/store/ls109sv311n7wqw85kbkqcdwrsqrlca9-lr-1.3/bin/lr
gzipping man pages under /nix/store/ls109sv311n7wqw85kbkqcdwrsqrlca9-lr-1.3/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ls109sv311n7wqw85kbkqcdwrsqrlca9-lr-1.3/bin
patching script interpreter paths in /nix/store/ls109sv311n7wqw85kbkqcdwrsqrlca9-lr-1.3
checking for references to /build in /nix/store/ls109sv311n7wqw85kbkqcdwrsqrlca9-lr-1.3...
/nix/store/ls109sv311n7wqw85kbkqcdwrsqrlca9-lr-1.3
```
