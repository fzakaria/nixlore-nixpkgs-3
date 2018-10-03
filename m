From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: remove unused build inputs, drop wrapper
Date: Wed, 03 Oct 2018 09:14:15 +0000
Message-ID: <47724.c426566328@nixpkgs.nixlore.dev>
In-Reply-To: <47724@nixpkgs.nixlore.dev>
References: <47724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47724#issuecomment-426566328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47724&attempt_id=8b895d15-4df0-4002-9ac7-d33ad02e9f2b)

Attempted: st

Partial log (click to expand)
```
Please see the README file regarding the terminfo entry of st.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rhjk47bd37jinhy55wqjdpp9r1pknanm-st-0.8.1
shrinking /nix/store/rhjk47bd37jinhy55wqjdpp9r1pknanm-st-0.8.1/bin/st
gzipping man pages under /nix/store/rhjk47bd37jinhy55wqjdpp9r1pknanm-st-0.8.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhjk47bd37jinhy55wqjdpp9r1pknanm-st-0.8.1/bin
patching script interpreter paths in /nix/store/rhjk47bd37jinhy55wqjdpp9r1pknanm-st-0.8.1
checking for references to /build in /nix/store/rhjk47bd37jinhy55wqjdpp9r1pknanm-st-0.8.1...
/nix/store/rhjk47bd37jinhy55wqjdpp9r1pknanm-st-0.8.1
```
