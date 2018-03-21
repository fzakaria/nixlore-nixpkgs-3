From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: fix build on darwin
Date: Wed, 21 Mar 2018 18:37:10 +0000
Message-ID: <36992.c375052056@nixpkgs.nixlore.dev>
In-Reply-To: <36992@nixpkgs.nixlore.dev>
References: <36992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36992#issuecomment-375052056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36992&attempt_id=050d2fbe-9b6f-472b-b80f-9e70f98e6dd4)

Attempted: profanity

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1
shrinking /nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1/bin/profanity
shrinking /nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1/lib/libprofanity.so
gzipping man pages under /nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1/lib  /nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1/bin
patching script interpreter paths in /nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1
checking for references to /build in /nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1...
/nix/store/4lq7cfwkvwadznkxapfpxxs2yx8lwfcx-profanity-0.5.1
```
