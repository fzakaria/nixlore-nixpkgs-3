From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.nipype: fix build
Date: Sat, 31 Mar 2018 15:25:05 +0000
Message-ID: <37952.c377700705@nixpkgs.nixlore.dev>
In-Reply-To: <37952@nixpkgs.nixlore.dev>
References: <37952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37952#issuecomment-377700705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37952&attempt_id=59a6b762-45ff-49d5-a67c-5d9952481c60)

Attempted: python2.pkgs.nipype, python3.pkgs.nipype

Partial log (click to expand)
```
/build/nipype-1.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l41f81arx7lgcsq3ayxyfic45an93y8d-python3.6-nipype-1.0.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l41f81arx7lgcsq3ayxyfic45an93y8d-python3.6-nipype-1.0.1/lib  /nix/store/l41f81arx7lgcsq3ayxyfic45an93y8d-python3.6-nipype-1.0.1/bin
patching script interpreter paths in /nix/store/l41f81arx7lgcsq3ayxyfic45an93y8d-python3.6-nipype-1.0.1
checking for references to /build in /nix/store/l41f81arx7lgcsq3ayxyfic45an93y8d-python3.6-nipype-1.0.1...
wrapping `/nix/store/l41f81arx7lgcsq3ayxyfic45an93y8d-python3.6-nipype-1.0.1/bin/nipypecli'...
/nix/store/62w565xs1qskzdy4gziw7gjvjkh458xj-python2.7-nipype-1.0.1
/nix/store/l41f81arx7lgcsq3ayxyfic45an93y8d-python3.6-nipype-1.0.1
```
