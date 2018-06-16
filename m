From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the problem of kiwisolver not compling in macOS
Date: Sat, 16 Jun 2018 00:25:22 +0000
Message-ID: <42074.c397772410@nixpkgs.nixlore.dev>
In-Reply-To: <42074@nixpkgs.nixlore.dev>
References: <42074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42074#issuecomment-397772410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42074&attempt_id=26cc515b-5e83-4ed4-b248-9ac085a09af4)

Attempted: python.pkgs.kiwisolver, python3.pkgs.kiwisolver

Partial log (click to expand)
```
Installing collected packages: kiwisolver
Successfully installed kiwisolver-1.0.1
/build/kiwisolver-1.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8askmg5b9dbfgxvkp7jzq1jj61m74svm-python2.7-kiwisolver-1.0.1
shrinking /nix/store/8askmg5b9dbfgxvkp7jzq1jj61m74svm-python2.7-kiwisolver-1.0.1/lib/python2.7/site-packages/kiwisolver.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8askmg5b9dbfgxvkp7jzq1jj61m74svm-python2.7-kiwisolver-1.0.1/lib
patching script interpreter paths in /nix/store/8askmg5b9dbfgxvkp7jzq1jj61m74svm-python2.7-kiwisolver-1.0.1
checking for references to /build in /nix/store/8askmg5b9dbfgxvkp7jzq1jj61m74svm-python2.7-kiwisolver-1.0.1...
```
