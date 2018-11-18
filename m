From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: init at 1.1.0
Date: Sun, 18 Nov 2018 22:04:24 +0000
Message-ID: <50630.c439729911@nixpkgs.nixlore.dev>
In-Reply-To: <50630@nixpkgs.nixlore.dev>
References: <50630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50630#issuecomment-439729911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50630&attempt_id=a68e3d74-29bf-4ecf-97e7-137b5c0f9f45)

Attempted: morph

Partial log (click to expand)
```
shrinking /nix/store/s8lw3r076xfqy2rz115ams4gwxbp3h6n-morph-1.1.0-bin/bin/morph
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s8lw3r076xfqy2rz115ams4gwxbp3h6n-morph-1.1.0-bin/bin
patching script interpreter paths in /nix/store/s8lw3r076xfqy2rz115ams4gwxbp3h6n-morph-1.1.0-bin
checking for references to /build in /nix/store/s8lw3r076xfqy2rz115ams4gwxbp3h6n-morph-1.1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/vhqxw5vzmhdyg4zk283b5ijjnsggyfmb-morph-1.1.0-lib
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vhqxw5vzmhdyg4zk283b5ijjnsggyfmb-morph-1.1.0-lib
checking for references to /build in /nix/store/vhqxw5vzmhdyg4zk283b5ijjnsggyfmb-morph-1.1.0-lib...
/nix/store/bjfxli6qnzi9r52aax7k95lf95amkgd6-morph-1.1.0
```
