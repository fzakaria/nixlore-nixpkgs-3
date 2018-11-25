From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskew: init at 1.25
Date: Sun, 25 Nov 2018 04:40:23 +0000
Message-ID: <51011.c441414910@nixpkgs.nixlore.dev>
In-Reply-To: <51011@nixpkgs.nixlore.dev>
References: <51011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51011#issuecomment-441414910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51011&attempt_id=098770e4-58da-4748-a627-423e60c76bcf)

Attempted: deskew

Partial log (click to expand)
```
18 note(s) issued
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s9gccygdzz0x45yjr90z00afajr22g81-deskew-1.25
shrinking /nix/store/s9gccygdzz0x45yjr90z00afajr22g81-deskew-1.25/bin/deskew
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9gccygdzz0x45yjr90z00afajr22g81-deskew-1.25/bin
patching script interpreter paths in /nix/store/s9gccygdzz0x45yjr90z00afajr22g81-deskew-1.25
checking for references to /build in /nix/store/s9gccygdzz0x45yjr90z00afajr22g81-deskew-1.25...
/nix/store/s9gccygdzz0x45yjr90z00afajr22g81-deskew-1.25
```
