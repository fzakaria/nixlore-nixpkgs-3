From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rw: init at 1.0
Date: Thu, 19 Apr 2018 12:53:35 +0000
Message-ID: <39150.c382722988@nixpkgs.nixlore.dev>
In-Reply-To: <39150@nixpkgs.nixlore.dev>
References: <39150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39150#issuecomment-382722988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39150&attempt_id=a4b59947-7dd9-4dc7-b19e-c4031df90766)

Attempted: rw

Partial log (click to expand)
```
cp rw.1 /nix/store/pvi0c1kpn1r63pc7xgdsqr4x6xzjp22q-rw-1.0/share/man/man1/rw.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvi0c1kpn1r63pc7xgdsqr4x6xzjp22q-rw-1.0
shrinking /nix/store/pvi0c1kpn1r63pc7xgdsqr4x6xzjp22q-rw-1.0/bin/rw
gzipping man pages under /nix/store/pvi0c1kpn1r63pc7xgdsqr4x6xzjp22q-rw-1.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvi0c1kpn1r63pc7xgdsqr4x6xzjp22q-rw-1.0/bin
patching script interpreter paths in /nix/store/pvi0c1kpn1r63pc7xgdsqr4x6xzjp22q-rw-1.0
checking for references to /build in /nix/store/pvi0c1kpn1r63pc7xgdsqr4x6xzjp22q-rw-1.0...
/nix/store/pvi0c1kpn1r63pc7xgdsqr4x6xzjp22q-rw-1.0
```
