From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.03] PostgreSQL 10.5, 9.6.10, 9.5.14, 9.4.19 & 9.3.24 updates
Date: Thu, 16 Aug 2018 20:35:57 +0000
Message-ID: <45147.c413676459@nixpkgs.nixlore.dev>
In-Reply-To: <45147@nixpkgs.nixlore.dev>
References: <45147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45147#issuecomment-413676459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45147&attempt_id=ea777249-0ea2-4095-bc4b-36e42d9856e3)

Attempted: postgresql100, postgresql93, postgresql94, postgresql95, postgresql96

Partial log (click to expand)
```
checking for references to /build in /nix/store/aaaq0jaijgddbb55bn5f4npnf9z75hqy-postgresql-9.6.10-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/vmw92jcsfaknvwdlcb14bmidyfazb8jz-postgresql-9.6.10-doc
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/vmw92jcsfaknvwdlcb14bmidyfazb8jz-postgresql-9.6.10-doc
checking for references to /build in /nix/store/vmw92jcsfaknvwdlcb14bmidyfazb8jz-postgresql-9.6.10-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/nskz497gbxps6p4ba30xyir0r3cgbq17-postgresql-9.6.10-man
gzipping man pages under /nix/store/nskz497gbxps6p4ba30xyir0r3cgbq17-postgresql-9.6.10-man/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/nskz497gbxps6p4ba30xyir0r3cgbq17-postgresql-9.6.10-man
checking for references to /build in /nix/store/nskz497gbxps6p4ba30xyir0r3cgbq17-postgresql-9.6.10-man...
```
