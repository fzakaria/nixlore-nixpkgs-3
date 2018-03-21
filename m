From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: fix build on darwin
Date: Wed, 21 Mar 2018 18:34:50 +0000
Message-ID: <36992.c375051373@nixpkgs.nixlore.dev>
In-Reply-To: <36992@nixpkgs.nixlore.dev>
References: <36992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36992#issuecomment-375051373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36992&attempt_id=c94c80e8-f9df-44a4-8609-e8225c406a73)

Attempted: profanity

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1
shrinking /nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1/bin/profanity
shrinking /nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1/lib/libprofanity.so
gzipping man pages under /nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1/lib  /nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1/bin
patching script interpreter paths in /nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1
checking for references to /tmp/nix-build-profanity-0.5.1.drv-0 in /nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1...
/nix/store/5snfy7gm2yznddzc05h0xhnl6svzkd78-profanity-0.5.1
```
