From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.3.1 -> 0.4.0
Date: Thu, 03 May 2018 23:03:21 +0000
Message-ID: <39952.c386462502@nixpkgs.nixlore.dev>
In-Reply-To: <39952@nixpkgs.nixlore.dev>
References: <39952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39952#issuecomment-386462502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39952&attempt_id=3a86adf7-c5dc-486a-b079-31684f7b84fe)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x1ls2fgf69amy46k683am6yyh023zmgf-nheko-0.4.0
shrinking /nix/store/x1ls2fgf69amy46k683am6yyh023zmgf-nheko-0.4.0/bin/nheko
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1ls2fgf69amy46k683am6yyh023zmgf-nheko-0.4.0/bin
patching script interpreter paths in /nix/store/x1ls2fgf69amy46k683am6yyh023zmgf-nheko-0.4.0
checking for references to /build in /nix/store/x1ls2fgf69amy46k683am6yyh023zmgf-nheko-0.4.0...
postPatchMkspecs
/nix/store/x1ls2fgf69amy46k683am6yyh023zmgf-nheko-0.4.0
```
