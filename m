From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: Add dependency on doxygen and xmlto
Date: Mon, 05 Mar 2018 11:20:46 +0000
Message-ID: <36334.c370389151@nixpkgs.nixlore.dev>
In-Reply-To: <36334@nixpkgs.nixlore.dev>
References: <36334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36334#issuecomment-370389151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36334&attempt_id=55ec9844-105e-4aed-b015-ed27058d885c)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libpqxx-6.1.0.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/crcdg1srjj4dzz999qbfldnqpmcn1knn-libpqxx-6.1.0
shrinking /nix/store/crcdg1srjj4dzz999qbfldnqpmcn1knn-libpqxx-6.1.0/lib/libpqxx-6.1.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/crcdg1srjj4dzz999qbfldnqpmcn1knn-libpqxx-6.1.0/lib  /nix/store/crcdg1srjj4dzz999qbfldnqpmcn1knn-libpqxx-6.1.0/bin 
patching script interpreter paths in /nix/store/crcdg1srjj4dzz999qbfldnqpmcn1knn-libpqxx-6.1.0
/nix/store/crcdg1srjj4dzz999qbfldnqpmcn1knn-libpqxx-6.1.0/bin/pqxx-config: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-libpqxx-6.1.0.drv-0 in /nix/store/crcdg1srjj4dzz999qbfldnqpmcn1knn-libpqxx-6.1.0...
/nix/store/crcdg1srjj4dzz999qbfldnqpmcn1knn-libpqxx-6.1.0
```
