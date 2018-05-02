From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfgrep: 2.0.1 -> 2.1.0
Date: Wed, 02 May 2018 18:37:57 +0000
Message-ID: <39875.c386078464@nixpkgs.nixlore.dev>
In-Reply-To: <39875@nixpkgs.nixlore.dev>
References: <39875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39875#issuecomment-386078464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39875&attempt_id=8043a831-0f12-4d73-a506-e14773d15372)

Attempted: pdfgrep

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/di48w536rcampc8cx9wwn5hs80rk6aih-pdfgrep-2.1.0
shrinking /nix/store/di48w536rcampc8cx9wwn5hs80rk6aih-pdfgrep-2.1.0/bin/pdfgrep
gzipping man pages under /nix/store/di48w536rcampc8cx9wwn5hs80rk6aih-pdfgrep-2.1.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/di48w536rcampc8cx9wwn5hs80rk6aih-pdfgrep-2.1.0/bin
patching script interpreter paths in /nix/store/di48w536rcampc8cx9wwn5hs80rk6aih-pdfgrep-2.1.0
checking for references to /build in /nix/store/di48w536rcampc8cx9wwn5hs80rk6aih-pdfgrep-2.1.0...
/nix/store/di48w536rcampc8cx9wwn5hs80rk6aih-pdfgrep-2.1.0
```
