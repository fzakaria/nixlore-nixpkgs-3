From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.7 -> 2.4.8
Date: Tue, 17 Apr 2018 09:53:29 +0000
Message-ID: <39051.c381928001@nixpkgs.nixlore.dev>
In-Reply-To: <39051@nixpkgs.nixlore.dev>
References: <39051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39051#issuecomment-381928001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39051&attempt_id=dbbbe9b2-dd2b-494f-9349-fd01ed307def)

Attempted: geoclue2

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2kq0qqrpfc0gwq189ibfqbwiglnxxrl7-geoclue-2.4.8/lib  /nix/store/2kq0qqrpfc0gwq189ibfqbwiglnxxrl7-geoclue-2.4.8/libexec
patching script interpreter paths in /nix/store/2kq0qqrpfc0gwq189ibfqbwiglnxxrl7-geoclue-2.4.8
checking for references to /build in /nix/store/2kq0qqrpfc0gwq189ibfqbwiglnxxrl7-geoclue-2.4.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/gfjsggq3n5y5zpn3f9gzg12swcsp8pan-geoclue-2.4.8-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gfjsggq3n5y5zpn3f9gzg12swcsp8pan-geoclue-2.4.8-dev/lib
patching script interpreter paths in /nix/store/gfjsggq3n5y5zpn3f9gzg12swcsp8pan-geoclue-2.4.8-dev
checking for references to /build in /nix/store/gfjsggq3n5y5zpn3f9gzg12swcsp8pan-geoclue-2.4.8-dev...
/nix/store/2kq0qqrpfc0gwq189ibfqbwiglnxxrl7-geoclue-2.4.8
```
