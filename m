From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigrokdecode: 0.5.1 -> 0.5.2
Date: Thu, 20 Sep 2018 15:56:26 +0000
Message-ID: <47001.c423236920@nixpkgs.nixlore.dev>
In-Reply-To: <47001@nixpkgs.nixlore.dev>
References: <47001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47001#issuecomment-423236920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47001&attempt_id=c99fc212-996b-46db-b252-3e9846cd476a)

Attempted: libsigrokdecode

Partial log (click to expand)
```
plugtrx sdcard srdhelper
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4rjb5m6znmdg0kwrn1cfhisdfl0cfq7i-libsigrokdecode-0.5.2
shrinking /nix/store/4rjb5m6znmdg0kwrn1cfhisdfl0cfq7i-libsigrokdecode-0.5.2/lib/libsigrokdecode.so.4.2.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4rjb5m6znmdg0kwrn1cfhisdfl0cfq7i-libsigrokdecode-0.5.2/lib
patching script interpreter paths in /nix/store/4rjb5m6znmdg0kwrn1cfhisdfl0cfq7i-libsigrokdecode-0.5.2
checking for references to /build in /nix/store/4rjb5m6znmdg0kwrn1cfhisdfl0cfq7i-libsigrokdecode-0.5.2...
/nix/store/4rjb5m6znmdg0kwrn1cfhisdfl0cfq7i-libsigrokdecode-0.5.2
```
