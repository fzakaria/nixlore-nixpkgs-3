From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 10.80 -> 11.01
Date: Fri, 29 Jun 2018 08:28:01 +0000
Message-ID: <42757.c401286221@nixpkgs.nixlore.dev>
In-Reply-To: <42757@nixpkgs.nixlore.dev>
References: <42757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42757#issuecomment-401286221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42757&attempt_id=897ab270-322f-46f4-94b4-e4dc17cf093a)

Attempted: exiftool

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qvx2kck8scnw2j3z52n8l7mqfy5yxpab-perl-Image-ExifTool-11.01/lib  /nix/store/qvx2kck8scnw2j3z52n8l7mqfy5yxpab-perl-Image-ExifTool-11.01/bin
patching script interpreter paths in /nix/store/qvx2kck8scnw2j3z52n8l7mqfy5yxpab-perl-Image-ExifTool-11.01
checking for references to /build in /nix/store/qvx2kck8scnw2j3z52n8l7mqfy5yxpab-perl-Image-ExifTool-11.01...
shrinking RPATHs of ELF executables and libraries in /nix/store/hsm2knh6qr02w1mx5iq80pvd1gx93519-perl-Image-ExifTool-11.01-devdoc
gzipping man pages under /nix/store/hsm2knh6qr02w1mx5iq80pvd1gx93519-perl-Image-ExifTool-11.01-devdoc/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hsm2knh6qr02w1mx5iq80pvd1gx93519-perl-Image-ExifTool-11.01-devdoc
checking for references to /build in /nix/store/hsm2knh6qr02w1mx5iq80pvd1gx93519-perl-Image-ExifTool-11.01-devdoc...
/nix/store/qvx2kck8scnw2j3z52n8l7mqfy5yxpab-perl-Image-ExifTool-11.01
```
