From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build failures with DBD-SQLite
Date: Sat, 10 Feb 2018 08:19:57 +0000
Message-ID: <34688.c364635331@nixpkgs.nixlore.dev>
In-Reply-To: <34688@nixpkgs.nixlore.dev>
References: <34688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34688#issuecomment-364635331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34688&attempt_id=e20117e3-e607-4d23-a3f7-7ce92d0fb4e6)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgq89klh00gvv9hw05xv7pjscywhb7m0-perl-DBD-SQLite-1.55_07/lib 
patching script interpreter paths in /nix/store/hgq89klh00gvv9hw05xv7pjscywhb7m0-perl-DBD-SQLite-1.55_07
checking for references to /tmp/nix-build-perl-DBD-SQLite-1.55_07.drv-0 in /nix/store/hgq89klh00gvv9hw05xv7pjscywhb7m0-perl-DBD-SQLite-1.55_07...
shrinking RPATHs of ELF executables and libraries in /nix/store/7s9i6vzb4mn9iklkmdfp13yq1w83g7ij-perl-DBD-SQLite-1.55_07-devdoc
gzipping man pages under /nix/store/7s9i6vzb4mn9iklkmdfp13yq1w83g7ij-perl-DBD-SQLite-1.55_07-devdoc/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7s9i6vzb4mn9iklkmdfp13yq1w83g7ij-perl-DBD-SQLite-1.55_07-devdoc
checking for references to /tmp/nix-build-perl-DBD-SQLite-1.55_07.drv-0 in /nix/store/7s9i6vzb4mn9iklkmdfp13yq1w83g7ij-perl-DBD-SQLite-1.55_07-devdoc...
/nix/store/hgq89klh00gvv9hw05xv7pjscywhb7m0-perl-DBD-SQLite-1.55_07
```
