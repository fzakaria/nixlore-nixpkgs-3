From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsscsi: 0.28 -> 0.29
Date: Thu, 17 May 2018 12:04:07 +0000
Message-ID: <40663.c389843035@nixpkgs.nixlore.dev>
In-Reply-To: <40663@nixpkgs.nixlore.dev>
References: <40663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40663#issuecomment-389843035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40663&attempt_id=dbf472b1-d836-40db-bbe6-8d31c1025b44)

Attempted: lsscsi

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lsscsi-0.29'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b7zs0iscdlxi5yv4nfs11pl0bn0m4k1v-lsscsi-0.29
shrinking /nix/store/b7zs0iscdlxi5yv4nfs11pl0bn0m4k1v-lsscsi-0.29/bin/lsscsi
gzipping man pages under /nix/store/b7zs0iscdlxi5yv4nfs11pl0bn0m4k1v-lsscsi-0.29/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7zs0iscdlxi5yv4nfs11pl0bn0m4k1v-lsscsi-0.29/bin
patching script interpreter paths in /nix/store/b7zs0iscdlxi5yv4nfs11pl0bn0m4k1v-lsscsi-0.29
checking for references to /build in /nix/store/b7zs0iscdlxi5yv4nfs11pl0bn0m4k1v-lsscsi-0.29...
/nix/store/b7zs0iscdlxi5yv4nfs11pl0bn0m4k1v-lsscsi-0.29
```
