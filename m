From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cryptominisat: 5.0.1 -> 5.6.3, enable "full", run tests
Date: Mon, 16 Jul 2018 02:38:39 +0000
Message-ID: <43594.c405138163@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594#issuecomment-405138163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43594&attempt_id=4a6d9589-e234-4249-8301-22be86a9a53b)

Attempted: cryptominisat

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3
shrinking /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3/bin/cryptominisat5
shrinking /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3/bin/cryptominisat5_simple
shrinking /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3/lib/python2.7/site-packages/pycryptosat.so
shrinking /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3/lib/libcryptominisat5.so.5.6
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3/lib  /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3/bin
patching script interpreter paths in /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3
checking for references to /build in /nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3...
/nix/store/g1zxc48sa92pq4m5r147i8ccr35rhq0g-cryptominisat-5.6.3
```
