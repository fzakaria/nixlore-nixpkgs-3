From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.80 -> 1.00.91
Date: Fri, 04 May 2018 15:23:25 +0000
Message-ID: <39963.c386635479@nixpkgs.nixlore.dev>
In-Reply-To: <39963@nixpkgs.nixlore.dev>
References: <39963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39963#issuecomment-386635479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39963&attempt_id=41f6cabf-92c7-4a61-b123-3d70ae1bdbdb)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91/bin/tdspool
shrinking /nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91/lib/libsybdb.so.5.1.0
shrinking /nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91/lib/libct.so.4.0.0
gzipping man pages under /nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91/lib  /nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91/bin
patching script interpreter paths in /nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91
/nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91...
/nix/store/qha94k58h49r2qdfv09qcw9cd5m581jx-freetds-1.00.91
```
