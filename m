From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 23:20:03 +0000
Message-ID: <50302.c438476049@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438476049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50302&attempt_id=4f921aaa-9c7e-4dbc-a7c2-cc5d75338b73)

Attempted: libredirect

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p9nkdadfwmw121jinmnlay30gr0i9nbp-libredirect-0/lib
patching script interpreter paths in /nix/store/p9nkdadfwmw121jinmnlay30gr0i9nbp-libredirect-0
checking for references to /build in /nix/store/p9nkdadfwmw121jinmnlay30gr0i9nbp-libredirect-0...
shrinking RPATHs of ELF executables and libraries in /nix/store/kzalzbhqciaws120irlnmc9sjd79y5ay-libredirect-0-hook
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kzalzbhqciaws120irlnmc9sjd79y5ay-libredirect-0-hook
checking for references to /build in /nix/store/kzalzbhqciaws120irlnmc9sjd79y5ay-libredirect-0-hook...
running install tests
/nix/store/p9nkdadfwmw121jinmnlay30gr0i9nbp-libredirect-0
```
