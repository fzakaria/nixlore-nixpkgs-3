From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.08.14 -> 18.09.16
Date: Thu, 20 Sep 2018 12:01:12 +0000
Message-ID: <46963.c423157256@nixpkgs.nixlore.dev>
In-Reply-To: <46963@nixpkgs.nixlore.dev>
References: <46963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46963#issuecomment-423157256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46963&attempt_id=8ded23c7-98f1-4ef7-8517-521de93bb2e9)

Attempted: shotcut

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mk0shk7drxhcc7348925isi9hisrry0s-shotcut-18.09.16
shrinking /nix/store/mk0shk7drxhcc7348925isi9hisrry0s-shotcut-18.09.16/bin/.shotcut-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mk0shk7drxhcc7348925isi9hisrry0s-shotcut-18.09.16/bin
patching script interpreter paths in /nix/store/mk0shk7drxhcc7348925isi9hisrry0s-shotcut-18.09.16
/nix/store/mk0shk7drxhcc7348925isi9hisrry0s-shotcut-18.09.16/share/shotcut/qml/export-edl/rebuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mk0shk7drxhcc7348925isi9hisrry0s-shotcut-18.09.16...
postPatchMkspecs
postPatchMkspecs
/nix/store/mk0shk7drxhcc7348925isi9hisrry0s-shotcut-18.09.16
```
