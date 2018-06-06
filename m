From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutemaze: 1.2.2 -> 1.2.3
Date: Wed, 06 Jun 2018 12:49:47 +0000
Message-ID: <41572.c395056619@nixpkgs.nixlore.dev>
In-Reply-To: <41572@nixpkgs.nixlore.dev>
References: <41572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41572#issuecomment-395056619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41572&attempt_id=03376485-f669-4499-96db-d783a9ea277c)

Attempted: cutemaze

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/58hzjhgbj54w61zmbfcv1v5qi55mxb2a-cutemaze-1.2.3
shrinking /nix/store/58hzjhgbj54w61zmbfcv1v5qi55mxb2a-cutemaze-1.2.3/bin/cutemaze
gzipping man pages under /nix/store/58hzjhgbj54w61zmbfcv1v5qi55mxb2a-cutemaze-1.2.3/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/58hzjhgbj54w61zmbfcv1v5qi55mxb2a-cutemaze-1.2.3/bin
patching script interpreter paths in /nix/store/58hzjhgbj54w61zmbfcv1v5qi55mxb2a-cutemaze-1.2.3
checking for references to /build in /nix/store/58hzjhgbj54w61zmbfcv1v5qi55mxb2a-cutemaze-1.2.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/58hzjhgbj54w61zmbfcv1v5qi55mxb2a-cutemaze-1.2.3
```
