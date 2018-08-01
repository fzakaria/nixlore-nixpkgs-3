From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmtool: init at 0.2.4
Date: Wed, 01 Aug 2018 09:38:02 +0000
Message-ID: <43975.c409515663@nixpkgs.nixlore.dev>
In-Reply-To: <43975@nixpkgs.nixlore.dev>
References: <43975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43975#issuecomment-409515663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43975&attempt_id=bc898a3b-b908-4b95-a6cd-7e564051af33)

Attempted: ldmtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4
shrinking /nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4/lib/libldm-1.0.so.0.0.0
shrinking /nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4/bin/ldmtool
gzipping man pages under /nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4/lib  /nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4/bin
patching script interpreter paths in /nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4
checking for references to /build in /nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4...
/nix/store/xf78axj21w1bjx08f58ng39s56fphy3c-ldmtool-0.2.4
```
