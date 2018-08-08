From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.7.1 -> 0.8.0
Date: Wed, 08 Aug 2018 05:17:27 +0000
Message-ID: <44670.c411288098@nixpkgs.nixlore.dev>
In-Reply-To: <44670@nixpkgs.nixlore.dev>
References: <44670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44670#issuecomment-411288098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44670&attempt_id=92e07cc7-c449-47cb-b463-7debd468250b)

Attempted: usbredir

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ds2j46019f6m9d1hdczfn42kc0lcd2vz-usbredir-0.8.0/lib  /nix/store/ds2j46019f6m9d1hdczfn42kc0lcd2vz-usbredir-0.8.0/sbin
patching script interpreter paths in /nix/store/ds2j46019f6m9d1hdczfn42kc0lcd2vz-usbredir-0.8.0
checking for references to /build in /nix/store/ds2j46019f6m9d1hdczfn42kc0lcd2vz-usbredir-0.8.0...
moving /nix/store/ds2j46019f6m9d1hdczfn42kc0lcd2vz-usbredir-0.8.0/sbin/* to /nix/store/ds2j46019f6m9d1hdczfn42kc0lcd2vz-usbredir-0.8.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/yzphb8pwi7mby8xqwb0wir3ziv1v0ga2-usbredir-0.8.0-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzphb8pwi7mby8xqwb0wir3ziv1v0ga2-usbredir-0.8.0-dev/lib
patching script interpreter paths in /nix/store/yzphb8pwi7mby8xqwb0wir3ziv1v0ga2-usbredir-0.8.0-dev
checking for references to /build in /nix/store/yzphb8pwi7mby8xqwb0wir3ziv1v0ga2-usbredir-0.8.0-dev...
/nix/store/ds2j46019f6m9d1hdczfn42kc0lcd2vz-usbredir-0.8.0
```
