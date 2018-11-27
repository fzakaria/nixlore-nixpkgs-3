From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 3.0.1 -> 3.1.0
Date: Tue, 27 Nov 2018 16:09:30 +0000
Message-ID: <51116.c442116272@nixpkgs.nixlore.dev>
In-Reply-To: <51116@nixpkgs.nixlore.dev>
References: <51116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51116#issuecomment-442116272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51116&attempt_id=91a288b6-41df-4258-adba-9283cb959e7b)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0/lib/libr_lang.so.3.1.0
shrinking /nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0/lib/libr_flag.so.3.1.0
shrinking /nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0/lib/libr_reg.so.3.1.0
gzipping man pages under /nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0/lib  /nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0/bin
patching script interpreter paths in /nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0
/nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0...
cannot link '/nix/store/.links/01m1pgf8ixdqpsz94isxm237q9azyivvfp360wnvq14d17vrws9c' to '/nix/store/ccfhpxxvjbmw2flk7y2s5nl37y0pniqr-radare2-3.1.0/lib/libr_util.so': No space left on device
```
