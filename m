From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: init at 0.4.6
Date: Fri, 04 May 2018 14:27:23 +0000
Message-ID: <39968.c386618640@nixpkgs.nixlore.dev>
In-Reply-To: <39968@nixpkgs.nixlore.dev>
References: <39968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39968#issuecomment-386618640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39968&attempt_id=aee2bdea-c6f7-4953-980a-62fee56747c6)

Attempted: xidlehook

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cw3cgd88p6p0yy2ifxww20nf4m7azn8p-xidlehook-0.4.6
shrinking /nix/store/cw3cgd88p6p0yy2ifxww20nf4m7azn8p-xidlehook-0.4.6/bin/.xidlehook-wrapped
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cw3cgd88p6p0yy2ifxww20nf4m7azn8p-xidlehook-0.4.6/bin
patching script interpreter paths in /nix/store/cw3cgd88p6p0yy2ifxww20nf4m7azn8p-xidlehook-0.4.6
checking for references to /build in /nix/store/cw3cgd88p6p0yy2ifxww20nf4m7azn8p-xidlehook-0.4.6...
/nix/store/cw3cgd88p6p0yy2ifxww20nf4m7azn8p-xidlehook-0.4.6
```
