From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymssql: init at 2.1.4
Date: Mon, 19 Nov 2018 17:47:48 +0000
Message-ID: <50699.c439981726@nixpkgs.nixlore.dev>
In-Reply-To: <50699@nixpkgs.nixlore.dev>
References: <50699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50699#issuecomment-439981726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50699&attempt_id=8bcc514e-e916-41a7-b18f-a94d53d368d7)

Attempted: python2.pkgs.pymssql, python3.pkgs.pymssql

Partial log (click to expand)
```
Processing ./pymssql-2.1.4-cp36-cp36m-macosx_10_6_x86_64.whl
Installing collected packages: pymssql
Successfully installed pymssql-2.1.4
/private/tmp/nix-build-python3.6-pymssql-2.1.4.drv-0/pymssql-2.1.4
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwjs32dqw5wkcxj1i2j1ibp57xahfmpp-python3.6-pymssql-2.1.4/lib
patching script interpreter paths in /nix/store/kwjs32dqw5wkcxj1i2j1ibp57xahfmpp-python3.6-pymssql-2.1.4
/nix/store/nkyd6avjnlfvyimaw7a5mw7r8j9j1nz3-python2.7-pymssql-2.1.4
/nix/store/kwjs32dqw5wkcxj1i2j1ibp57xahfmpp-python3.6-pymssql-2.1.4
```
