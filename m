From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: refactor extension packaging
Date: Thu, 19 Apr 2018 13:43:50 +0000
Message-ID: <39121.c382740913@nixpkgs.nixlore.dev>
In-Reply-To: <39121@nixpkgs.nixlore.dev>
References: <39121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39121#issuecomment-382740913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39121&attempt_id=4fbce543-0ddc-4357-9c77-ce319082990a)

Attempted: pass, pass-otp

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1
gzipping man pages under /nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1/lib  /nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1/bin
patching script interpreter paths in /nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1
/nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1/bin/pass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1/bin/passmenu: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1...
/nix/store/ljpsyxf3lnpfw1av0c4sb7b004ddf0n9-password-store-1.7.1
/nix/store/njzkkgii26azm84h942mvk1h2r2ax2as-password-store-1.7.1
```
