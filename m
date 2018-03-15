From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.32 -> 0.6.33
Date: Thu, 15 Mar 2018 01:50:00 +0000
Message-ID: <37051.c373233226@nixpkgs.nixlore.dev>
In-Reply-To: <37051@nixpkgs.nixlore.dev>
References: <37051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37051#issuecomment-373233226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37051&attempt_id=0b30c17b-4269-4d6b-8928-0a1ec724cb93)

Attempted: libsolv

Partial log (click to expand)
```
shrinking /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33/lib64/libsolvext.so.0
shrinking /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33/lib64/libsolv.so.0
gzipping man pages under /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33/lib64  /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33/bin
patching script interpreter paths in /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33
/nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33/bin/repo2solv.sh: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33...
moving /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33/lib64/* to /nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33/lib
/nix/store/a3bmb53k5hb50fsabap066ssb7hk134x-libsolv-0.6.33
```
