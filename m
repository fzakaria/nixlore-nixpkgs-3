From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.3 -> 0.4
Date: Thu, 26 Jul 2018 09:55:07 +0000
Message-ID: <44115.c408044059@nixpkgs.nixlore.dev>
In-Reply-To: <44115@nixpkgs.nixlore.dev>
References: <44115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44115#issuecomment-408044059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44115&attempt_id=ca95fce0-9225-46f7-b964-3ab756be6b63)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4/bin/set-mode'...
shrinking RPATHs of ELF executables and libraries in /nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4
shrinking /nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4/libexec/iwd
shrinking /nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4/bin/iwctl
shrinking /nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4/bin/iwmon
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4/libexec  /nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4/bin
patching script interpreter paths in /nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4
checking for references to /build in /nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4...
/nix/store/grhvnrqb38chmksxdhgrn45gspyr1cfv-iwd-0.4
```
