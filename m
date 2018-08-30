From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Thu, 30 Aug 2018 07:07:40 +0000
Message-ID: <45682.c417212846@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-417212846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=957dac80-7765-4172-8409-7bf5d8f45dfb)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/l8gwx27lmqbgbnil1wxnqrj90w83sskh-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/l8gwx27lmqbgbnil1wxnqrj90w83sskh-opencolorio-1.1.0
/nix/store/l8gwx27lmqbgbnil1wxnqrj90w83sskh-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l8gwx27lmqbgbnil1wxnqrj90w83sskh-opencolorio-1.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/4azvlx73j3xsi6gr4pg0js5v6s6l88yl-opencolorio-1.1.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4azvlx73j3xsi6gr4pg0js5v6s6l88yl-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/4azvlx73j3xsi6gr4pg0js5v6s6l88yl-opencolorio-1.1.0-dev
checking for references to /build in /nix/store/4azvlx73j3xsi6gr4pg0js5v6s6l88yl-opencolorio-1.1.0-dev...
/nix/store/38w6612msvi98wzfiw36iay4fkrmp68n-opencolorio-1.1.0-bin
```
