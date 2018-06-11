From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: fix a missed syscall in seccomp
Date: Mon, 11 Jun 2018 11:13:34 +0000
Message-ID: <41831.c396207961@nixpkgs.nixlore.dev>
In-Reply-To: <41831@nixpkgs.nixlore.dev>
References: <41831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41831#issuecomment-396207961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41831&attempt_id=b1fa35e6-01fd-45c8-8789-db2d1b6b982b)

Attempted: ntp

Partial log (click to expand)
```
shrinking /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/bin/ntpdate
shrinking /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/bin/ntpd
shrinking /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/bin/sntp
gzipping man pages under /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/libexec  /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/bin  /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/sbin
patching script interpreter paths in /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11
checking for references to /build in /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11...
moving /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/sbin/* to /nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11/bin
/nix/store/hfbszfn6dlq8r35x4ajv40fksp3hlf86-ntp-4.2.8p11
```
