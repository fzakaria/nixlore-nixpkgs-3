From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Wed, 30 May 2018 22:23:31 +0000
Message-ID: <41068.c393339105@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-393339105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=b302e719-dd6d-4eb4-87bd-fe5fcad8ded3)

Attempted: z3

Partial log (click to expand)
```
Z3Py was installed at /nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1/lib/python2.7/site-packages, make sure this directory is in your PYTHONPATH environment variable. @echo Z3 was successfully installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1
shrinking /nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1/lib/libz3.so
shrinking /nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1/bin/z3
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1/lib  /nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1/bin
patching script interpreter paths in /nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1
checking for references to /build in /nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1...
/nix/store/nbwnqz3sbh5g2b1xg0fpf63x29agckj5-z3-4.7.1
```
