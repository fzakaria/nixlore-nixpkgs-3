From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian_1_2_22: fix build
Date: Tue, 21 Aug 2018 09:38:48 +0000
Message-ID: <45424.c414614856@nixpkgs.nixlore.dev>
In-Reply-To: <45424@nixpkgs.nixlore.dev>
References: <45424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45424#issuecomment-414614856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45424&attempt_id=4fe3c985-dd31-4be0-b291-2063c24dbd17)

Attempted: xapian_1_2_22

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z3p5bbl7d51bxadpi61bjazmhrslhq4r-xapian-1.2.22-man
gzipping man pages under /nix/store/z3p5bbl7d51bxadpi61bjazmhrslhq4r-xapian-1.2.22-man/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z3p5bbl7d51bxadpi61bjazmhrslhq4r-xapian-1.2.22-man
checking for references to /build in /nix/store/z3p5bbl7d51bxadpi61bjazmhrslhq4r-xapian-1.2.22-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/lgyag5vqdxrbz3n4zqci98x5gm4xp82d-xapian-1.2.22-doc
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lgyag5vqdxrbz3n4zqci98x5gm4xp82d-xapian-1.2.22-doc
checking for references to /build in /nix/store/lgyag5vqdxrbz3n4zqci98x5gm4xp82d-xapian-1.2.22-doc...
/nix/store/cm63vw822ypkqv1v9lrdiqjzw6hxgww1-xapian-1.2.22
```
