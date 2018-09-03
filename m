From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keras: fix build by updating expected dependencies.
Date: Mon, 03 Sep 2018 18:26:15 +0000
Message-ID: <45992.c418173592@nixpkgs.nixlore.dev>
In-Reply-To: <45992@nixpkgs.nixlore.dev>
References: <45992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45992#issuecomment-418173592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45992&attempt_id=9d7efa7b-91be-4d4f-9d4b-7954b99e1efa)

Attempted: python3.pkgs.Keras

Partial log (click to expand)
```
Installing collected packages: Keras
Successfully installed Keras-2.2.2
/build/Keras-2.2.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sdy0i28s1gcm68v843dmq2pbpvwm3444-python3.6-Keras-2.2.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdy0i28s1gcm68v843dmq2pbpvwm3444-python3.6-Keras-2.2.2/lib
patching script interpreter paths in /nix/store/sdy0i28s1gcm68v843dmq2pbpvwm3444-python3.6-Keras-2.2.2
checking for references to /build in /nix/store/sdy0i28s1gcm68v843dmq2pbpvwm3444-python3.6-Keras-2.2.2...
/nix/store/sdy0i28s1gcm68v843dmq2pbpvwm3444-python3.6-Keras-2.2.2
```
