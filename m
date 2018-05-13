From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: re-add lapack without atlas
Date: Sun, 13 May 2018 21:21:29 +0000
Message-ID: <40458.c388656883@nixpkgs.nixlore.dev>
In-Reply-To: <40458@nixpkgs.nixlore.dev>
References: <40458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40458#issuecomment-388656883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40458&attempt_id=92019ef8-8026-4984-9d72-a27085e74701)

Attempted: giac

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/81cc4b8md6wybsca2r4pqsac04bpjy53-giac-1.4.9-59/lib  /nix/store/81cc4b8md6wybsca2r4pqsac04bpjy53-giac-1.4.9-59/bin
patching script interpreter paths in /nix/store/81cc4b8md6wybsca2r4pqsac04bpjy53-giac-1.4.9-59
/nix/store/81cc4b8md6wybsca2r4pqsac04bpjy53-giac-1.4.9-59/bin/pgiac: interpreter directive changed from "/usr/bin/perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/81cc4b8md6wybsca2r4pqsac04bpjy53-giac-1.4.9-59...
shrinking RPATHs of ELF executables and libraries in /nix/store/gcwyzlvh9zi6661vm860y640vvlwrhkm-giac-1.4.9-59-doc
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gcwyzlvh9zi6661vm860y640vvlwrhkm-giac-1.4.9-59-doc
checking for references to /build in /nix/store/gcwyzlvh9zi6661vm860y640vvlwrhkm-giac-1.4.9-59-doc...
/nix/store/81cc4b8md6wybsca2r4pqsac04bpjy53-giac-1.4.9-59
```
