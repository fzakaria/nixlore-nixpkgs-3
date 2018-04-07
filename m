From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.70 -> 1.00.80
Date: Sat, 07 Apr 2018 17:42:36 +0000
Message-ID: <38561.c379486762@nixpkgs.nixlore.dev>
In-Reply-To: <38561@nixpkgs.nixlore.dev>
References: <38561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38561#issuecomment-379486762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38561&attempt_id=c4db4b83-090b-4646-a4f4-38fcbb6a5d17)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80/bin/tdspool
shrinking /nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80/lib/libsybdb.so.5.1.0
shrinking /nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80/lib/libct.so.4.0.0
gzipping man pages under /nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80/lib  /nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80/bin
patching script interpreter paths in /nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80
/nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80...
/nix/store/pan8yw5qmbqqx2mphs3g72aykgq0y74v-freetds-1.00.80
```
