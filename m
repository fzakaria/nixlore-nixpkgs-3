From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Mon, 16 Apr 2018 06:05:19 +0000
Message-ID: <38653.c381489095@nixpkgs.nixlore.dev>
In-Reply-To: <38653@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#issuecomment-381489095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38653&attempt_id=5ab7f204-d095-436f-aab4-1da150b2ca8d)

Attempted: python2.pkgs.warrant, python3.pkgs.warrant

Partial log (click to expand)
```
Successfully installed warrant-0.6.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/km8yii01860ixjmjc2bi7nqcjcv5wqq9-python3.6-warrant-0.6.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/km8yii01860ixjmjc2bi7nqcjcv5wqq9-python3.6-warrant-0.6.1/lib
patching script interpreter paths in /nix/store/km8yii01860ixjmjc2bi7nqcjcv5wqq9-python3.6-warrant-0.6.1
checking for references to /build in /nix/store/km8yii01860ixjmjc2bi7nqcjcv5wqq9-python3.6-warrant-0.6.1...
/nix/store/79kyfmrpacjihq1ha58vvbj68k4zmxaw-python2.7-warrant-0.6.1
/nix/store/km8yii01860ixjmjc2bi7nqcjcv5wqq9-python3.6-warrant-0.6.1
```
