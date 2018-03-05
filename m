From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroidrpg: init at 0.16.1
Date: Mon, 05 Mar 2018 07:27:39 +0000
Message-ID: <36327.c370331741@nixpkgs.nixlore.dev>
In-Reply-To: <36327@nixpkgs.nixlore.dev>
References: <36327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36327#issuecomment-370331741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36327&attempt_id=dffb136f-4dca-4578-aa87-9596bea4ad87)

Partial log (click to expand)
```
test -z "/nix/store/iqkr7fxnb4sgmplr8kidvbqmdbxw8pz1-freedroidrpg-0.16.1/share/man/man6" || /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p "/nix/store/iqkr7fxnb4sgmplr8kidvbqmdbxw8pz1-freedroidrpg-0.16.1/share/man/man6"
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 freedroidRPG.6 '/nix/store/iqkr7fxnb4sgmplr8kidvbqmdbxw8pz1-freedroidrpg-0.16.1/share/man/man6'
make[2]: Leaving directory '/private/tmp/nix-build-freedroidrpg-0.16.1.drv-0/freedroidrpg-0.16.1'
make[1]: Leaving directory '/private/tmp/nix-build-freedroidrpg-0.16.1.drv-0/freedroidrpg-0.16.1'
post-installation fixup
gzipping man pages under /nix/store/iqkr7fxnb4sgmplr8kidvbqmdbxw8pz1-freedroidrpg-0.16.1/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iqkr7fxnb4sgmplr8kidvbqmdbxw8pz1-freedroidrpg-0.16.1/bin
patching script interpreter paths in /nix/store/iqkr7fxnb4sgmplr8kidvbqmdbxw8pz1-freedroidrpg-0.16.1
/nix/store/iqkr7fxnb4sgmplr8kidvbqmdbxw8pz1-freedroidrpg-0.16.1
```
