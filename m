From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.9.20 -> 1.10.4
Date: Fri, 07 Sep 2018 06:58:34 +0000
Message-ID: <46293.c419342552@nixpkgs.nixlore.dev>
In-Reply-To: <46293@nixpkgs.nixlore.dev>
References: <46293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46293#issuecomment-419342552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46293&attempt_id=6501518b-8bcb-4474-9de7-ba7ecf22cbb7)

Attempted: duo-unix

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4
shrinking /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4/lib/security/pam_duo.so
shrinking /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4/sbin/login_duo
gzipping man pages under /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4/lib  /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4/sbin
patching script interpreter paths in /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4
checking for references to /build in /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4...
moving /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4/sbin/* to /nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4/bin
/nix/store/94s1lw0rxa0h0pa84438q4az5ysmr1sv-duo-unix-1.10.4
```
