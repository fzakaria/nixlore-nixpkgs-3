From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20180510 -> 20180525
Date: Thu, 31 May 2018 08:01:51 +0000
Message-ID: <41304.c393445568@nixpkgs.nixlore.dev>
In-Reply-To: <41304@nixpkgs.nixlore.dev>
References: <41304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41304#issuecomment-393445568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41304&attempt_id=cde29297-8a92-46e9-9b3e-4c72e9f3ffdb)

Attempted: byacc

Partial log (click to expand)
```
mkdir -p /nix/store/3avpwh6zg2qj0ljgxgkkh7r087hbx107-byacc-20180525/bin
mkdir -p /nix/store/3avpwh6zg2qj0ljgxgkkh7r087hbx107-byacc-20180525/share/man/man1
/nix/store/l28y6zy1qfiqhpcs37kvclabj066a8v7-coreutils-8.29/bin/install -c yacc /nix/store/3avpwh6zg2qj0ljgxgkkh7r087hbx107-byacc-20180525/bin/`echo yacc        | sed 's/$//'       |sed 's,x,x,'|sed 's/$//'`
/nix/store/l28y6zy1qfiqhpcs37kvclabj066a8v7-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/3avpwh6zg2qj0ljgxgkkh7r087hbx107-byacc-20180525/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
gzipping man pages under /nix/store/3avpwh6zg2qj0ljgxgkkh7r087hbx107-byacc-20180525/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3avpwh6zg2qj0ljgxgkkh7r087hbx107-byacc-20180525/bin
patching script interpreter paths in /nix/store/3avpwh6zg2qj0ljgxgkkh7r087hbx107-byacc-20180525
/nix/store/3avpwh6zg2qj0ljgxgkkh7r087hbx107-byacc-20180525
```
