From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Thu, 02 Aug 2018 08:55:49 +0000
Message-ID: <43973.c409856161@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-409856161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43973&attempt_id=a672cdcb-66bd-4282-b58b-e1475312bb46)

Attempted: tesseract

Partial log (click to expand)
```
checking for references to /build in /nix/store/a1rb48ay518x6cmkx9m756fxkw109xnz-tesseract-3.05.00-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/kk0g46avz95n3kjv68yasrvb70i1z7ar-tesseract-3.05.00-man
gzipping man pages under /nix/store/kk0g46avz95n3kjv68yasrvb70i1z7ar-tesseract-3.05.00-man/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kk0g46avz95n3kjv68yasrvb70i1z7ar-tesseract-3.05.00-man
checking for references to /build in /nix/store/kk0g46avz95n3kjv68yasrvb70i1z7ar-tesseract-3.05.00-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/q5ilgp0szfc67awq8zrzw8cg6kybaih4-tesseract-3.05.00
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q5ilgp0szfc67awq8zrzw8cg6kybaih4-tesseract-3.05.00
checking for references to /build in /nix/store/q5ilgp0szfc67awq8zrzw8cg6kybaih4-tesseract-3.05.00...
```
