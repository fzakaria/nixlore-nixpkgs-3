From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20180510 -> 20180525
Date: Thu, 31 May 2018 08:02:14 +0000
Message-ID: <41304.c393445678@nixpkgs.nixlore.dev>
In-Reply-To: <41304@nixpkgs.nixlore.dev>
References: <41304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41304#issuecomment-393445678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41304&attempt_id=9aaf10bc-be55-42d2-8a15-bb8a2af56ab9)

Attempted: byacc

Partial log (click to expand)
```
/nix/store/nnkwjkcjqw94knaxpzwl7sysx72xab3z-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/im5k53c85365hzh0acc8pixmdlmj34v5-byacc-20180525/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/im5k53c85365hzh0acc8pixmdlmj34v5-byacc-20180525
shrinking /nix/store/im5k53c85365hzh0acc8pixmdlmj34v5-byacc-20180525/bin/yacc
gzipping man pages under /nix/store/im5k53c85365hzh0acc8pixmdlmj34v5-byacc-20180525/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/im5k53c85365hzh0acc8pixmdlmj34v5-byacc-20180525/bin
patching script interpreter paths in /nix/store/im5k53c85365hzh0acc8pixmdlmj34v5-byacc-20180525
checking for references to /build in /nix/store/im5k53c85365hzh0acc8pixmdlmj34v5-byacc-20180525...
/nix/store/im5k53c85365hzh0acc8pixmdlmj34v5-byacc-20180525
```
