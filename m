From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Fri, 14 Sep 2018 00:10:34 +0000
Message-ID: <46365.c421190424@nixpkgs.nixlore.dev>
In-Reply-To: <46365@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#issuecomment-421190424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46365&attempt_id=650a2e2e-c927-4ff3-a20c-2f10f0010739)

Attempted: bookworm, quilter, notejot, taxi, meteo, hashit, vocal, aesop

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/sym94y3dildyp3c4qrz2yyaidhhafmrn-vocal-2.2.0/bin/com.github.needle-and-thread.vocal
shrinking RPATHs of ELF executables and libraries in /nix/store/sym94y3dildyp3c4qrz2yyaidhhafmrn-vocal-2.2.0
shrinking /nix/store/sym94y3dildyp3c4qrz2yyaidhhafmrn-vocal-2.2.0/bin/.com.github.needle-and-thread.vocal-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sym94y3dildyp3c4qrz2yyaidhhafmrn-vocal-2.2.0/bin
patching script interpreter paths in /nix/store/sym94y3dildyp3c4qrz2yyaidhhafmrn-vocal-2.2.0
checking for references to /build in /nix/store/sym94y3dildyp3c4qrz2yyaidhhafmrn-vocal-2.2.0...
```
