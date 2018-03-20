From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_original: 8d -> 9c
Date: Tue, 20 Mar 2018 18:29:46 +0000
Message-ID: <37476.c374708178@nixpkgs.nixlore.dev>
In-Reply-To: <37476@nixpkgs.nixlore.dev>
References: <37476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37476#issuecomment-374708178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37476&attempt_id=ce9ce4d2-cb4c-4bcc-a0a1-75b0e10bee52)

Attempted: libjpeg_original

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x50hj4kjss0lpha16sdmnj0wkwrmivy-libjpeg-9c/lib
patching script interpreter paths in /nix/store/3x50hj4kjss0lpha16sdmnj0wkwrmivy-libjpeg-9c
checking for references to /tmp/nix-build-libjpeg-9c.drv-0 in /nix/store/3x50hj4kjss0lpha16sdmnj0wkwrmivy-libjpeg-9c...
shrinking RPATHs of ELF executables and libraries in /nix/store/g8313fgn7wvbk94xrrs5hzd1m0bsv5ar-libjpeg-9c-man
gzipping man pages under /nix/store/g8313fgn7wvbk94xrrs5hzd1m0bsv5ar-libjpeg-9c-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/g8313fgn7wvbk94xrrs5hzd1m0bsv5ar-libjpeg-9c-man
checking for references to /tmp/nix-build-libjpeg-9c.drv-0 in /nix/store/g8313fgn7wvbk94xrrs5hzd1m0bsv5ar-libjpeg-9c-man...
/nix/store/m070zrgfdkwdqz5p3klbw9r27iz38mjh-libjpeg-9c-bin
```
