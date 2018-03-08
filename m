From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fldigi: 3.23.15 -> 4.0.16
Date: Thu, 08 Mar 2018 15:19:05 +0000
Message-ID: <36517.c371518348@nixpkgs.nixlore.dev>
In-Reply-To: <36517@nixpkgs.nixlore.dev>
References: <36517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36517#issuecomment-371518348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36517&attempt_id=66604254-e8f7-481c-a210-058073213eb2)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vxx260nm7dk471pgh1090pp9xlm53hbs-fldigi-4.0.16
shrinking /nix/store/vxx260nm7dk471pgh1090pp9xlm53hbs-fldigi-4.0.16/bin/flarq
shrinking /nix/store/vxx260nm7dk471pgh1090pp9xlm53hbs-fldigi-4.0.16/bin/fldigi
gzipping man pages under /nix/store/vxx260nm7dk471pgh1090pp9xlm53hbs-fldigi-4.0.16/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vxx260nm7dk471pgh1090pp9xlm53hbs-fldigi-4.0.16/bin 
patching script interpreter paths in /nix/store/vxx260nm7dk471pgh1090pp9xlm53hbs-fldigi-4.0.16
checking for references to /tmp/nix-build-fldigi-4.0.16.drv-0 in /nix/store/vxx260nm7dk471pgh1090pp9xlm53hbs-fldigi-4.0.16...
/nix/store/vxx260nm7dk471pgh1090pp9xlm53hbs-fldigi-4.0.16
```
