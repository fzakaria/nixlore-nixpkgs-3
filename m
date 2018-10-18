From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Thu, 18 Oct 2018 11:24:59 +0000
Message-ID: <46844.c430972455@nixpkgs.nixlore.dev>
In-Reply-To: <46844@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#issuecomment-430972455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46844&attempt_id=e55f8b01-6d3b-4c0f-801a-368c4b85bc99)

Attempted: gImageReader

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/a3f6zvwqb5g5dy9r19b3f1l3vi32f2lf-gImageReader-3.2.99/bin/gimagereader-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/a3f6zvwqb5g5dy9r19b3f1l3vi32f2lf-gImageReader-3.2.99
shrinking /nix/store/a3f6zvwqb5g5dy9r19b3f1l3vi32f2lf-gImageReader-3.2.99/bin/.gimagereader-gtk-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3f6zvwqb5g5dy9r19b3f1l3vi32f2lf-gImageReader-3.2.99/bin
patching script interpreter paths in /nix/store/a3f6zvwqb5g5dy9r19b3f1l3vi32f2lf-gImageReader-3.2.99
checking for references to /build in /nix/store/a3f6zvwqb5g5dy9r19b3f1l3vi32f2lf-gImageReader-3.2.99...
/nix/store/a3f6zvwqb5g5dy9r19b3f1l3vi32f2lf-gImageReader-3.2.99
```
