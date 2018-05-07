From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.9.18 -> 1.9.20
Date: Mon, 07 May 2018 10:23:18 +0000
Message-ID: <40100.c387023538@nixpkgs.nixlore.dev>
In-Reply-To: <40100@nixpkgs.nixlore.dev>
References: <40100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40100#issuecomment-387023538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40100&attempt_id=9ef7625c-de77-49a5-b257-218ab1043550)

Attempted: ibus-engines.table

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20
gzipping man pages under /nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20/lib  /nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20/libexec  /nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20/bin
patching script interpreter paths in /nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20
/nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20/libexec/ibus-setup-table: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20/libexec/ibus-engine-table: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20/bin/ibus-table-createdb: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20...
/nix/store/lrshv3rsyhf24ppn9nv5xfjynpl76xph-ibus-table-1.9.20
```
