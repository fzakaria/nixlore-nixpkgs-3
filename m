From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymssql: init at 2.1.4
Date: Mon, 19 Nov 2018 15:33:35 +0000
Message-ID: <50699.c439933885@nixpkgs.nixlore.dev>
In-Reply-To: <50699@nixpkgs.nixlore.dev>
References: <50699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50699#issuecomment-439933885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50699&attempt_id=e2c2cd37-1167-4fa1-8531-d1cdaa3b91a3)

Attempted: python2.pkgs.pymssql, python3.pkgs.pymssql

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/miq4qyj4dcwdxpwba5k1gwx32iwq0iyl-python3.6-pymssql-2.1.4
shrinking /nix/store/miq4qyj4dcwdxpwba5k1gwx32iwq0iyl-python3.6-pymssql-2.1.4/lib/python3.6/site-packages/_mssql.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/miq4qyj4dcwdxpwba5k1gwx32iwq0iyl-python3.6-pymssql-2.1.4/lib/python3.6/site-packages/pymssql.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/miq4qyj4dcwdxpwba5k1gwx32iwq0iyl-python3.6-pymssql-2.1.4/lib
patching script interpreter paths in /nix/store/miq4qyj4dcwdxpwba5k1gwx32iwq0iyl-python3.6-pymssql-2.1.4
checking for references to /build in /nix/store/miq4qyj4dcwdxpwba5k1gwx32iwq0iyl-python3.6-pymssql-2.1.4...
/nix/store/68qm8zllkckplf6iyjphskc43j2w943h-python2.7-pymssql-2.1.4
/nix/store/miq4qyj4dcwdxpwba5k1gwx32iwq0iyl-python3.6-pymssql-2.1.4
```
