From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.4 -> 4.1.7
Date: Sat, 10 Nov 2018 14:57:07 +0000
Message-ID: <50178.c437589492@nixpkgs.nixlore.dev>
In-Reply-To: <50178@nixpkgs.nixlore.dev>
References: <50178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50178#issuecomment-437589492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50178&attempt_id=36b789f1-0a31-411e-9acb-c1cc50a194b8)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7
shrinking /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7/sbin/pdns_recursor
shrinking /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7/bin/rec_control
gzipping man pages under /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7/bin  /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7/sbin
patching script interpreter paths in /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7
checking for references to /build in /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7...
moving /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7/sbin/* to /nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7/bin
/nix/store/lfzsmc7j9f8dz002qikzfmin3azpgkrs-pdns-recursor-4.1.7
```
