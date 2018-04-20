From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.1.1 -> 6.2.2
Date: Fri, 20 Apr 2018 11:00:48 +0000
Message-ID: <39219.c383062057@nixpkgs.nixlore.dev>
In-Reply-To: <39219@nixpkgs.nixlore.dev>
References: <39219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39219#issuecomment-383062057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39219&attempt_id=abb3e7f2-a198-4b6f-92e3-1ad9c921ed5d)

Attempted: libpqxx

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fg3d1zn4gyv7sj1y6i85plddxjm74635-libpqxx-6.2.2
shrinking /nix/store/fg3d1zn4gyv7sj1y6i85plddxjm74635-libpqxx-6.2.2/lib/libpqxx-6.2.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fg3d1zn4gyv7sj1y6i85plddxjm74635-libpqxx-6.2.2/lib  /nix/store/fg3d1zn4gyv7sj1y6i85plddxjm74635-libpqxx-6.2.2/bin
patching script interpreter paths in /nix/store/fg3d1zn4gyv7sj1y6i85plddxjm74635-libpqxx-6.2.2
/nix/store/fg3d1zn4gyv7sj1y6i85plddxjm74635-libpqxx-6.2.2/bin/pqxx-config: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/fg3d1zn4gyv7sj1y6i85plddxjm74635-libpqxx-6.2.2...
/nix/store/fg3d1zn4gyv7sj1y6i85plddxjm74635-libpqxx-6.2.2
```
