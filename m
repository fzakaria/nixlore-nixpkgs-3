From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systrayhelper: init at 0.0.3
Date: Mon, 08 Oct 2018 19:02:14 +0000
Message-ID: <45997.c427944988@nixpkgs.nixlore.dev>
In-Reply-To: <45997@nixpkgs.nixlore.dev>
References: <45997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45997#issuecomment-427944988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45997&attempt_id=382b8f59-4a23-4388-9509-6aa7ab8466ca)

Attempted: systrayhelper

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h41yfbb1j23a1mhnd2hfcbndapkpx75a-systrayhelper-0.0.3-bin
shrinking /nix/store/h41yfbb1j23a1mhnd2hfcbndapkpx75a-systrayhelper-0.0.3-bin/bin/systrayhelper
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h41yfbb1j23a1mhnd2hfcbndapkpx75a-systrayhelper-0.0.3-bin/bin
patching script interpreter paths in /nix/store/h41yfbb1j23a1mhnd2hfcbndapkpx75a-systrayhelper-0.0.3-bin
checking for references to /build in /nix/store/h41yfbb1j23a1mhnd2hfcbndapkpx75a-systrayhelper-0.0.3-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/h41yfbb1j23a1mhnd2hfcbndapkpx75a-systrayhelper-0.0.3-bin
```
