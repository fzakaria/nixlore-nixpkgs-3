From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add pcre2 as build dep for searching in journalctl
Date: Mon, 30 Apr 2018 01:47:55 +0000
Message-ID: <39698.c385299980@nixpkgs.nixlore.dev>
In-Reply-To: <39698@nixpkgs.nixlore.dev>
References: <39698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39698#issuecomment-385299980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39698&attempt_id=1cb9baaa-6324-4f61-b89a-16cc477ff53b)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/l7z8r3dwpqm218qq5f9qx1z0z2hmfxgl-systemd-238-man/share/man/
strip is /nix/store/a8dd4rd03jylyb82ndx5r9f4rjp0nprn-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l7z8r3dwpqm218qq5f9qx1z0z2hmfxgl-systemd-238-man
checking for references to /build in /nix/store/l7z8r3dwpqm218qq5f9qx1z0z2hmfxgl-systemd-238-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/mz0570ldjx9gy6hrccp657zcjvli794l-systemd-238-dev
strip is /nix/store/a8dd4rd03jylyb82ndx5r9f4rjp0nprn-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mz0570ldjx9gy6hrccp657zcjvli794l-systemd-238-dev/lib
patching script interpreter paths in /nix/store/mz0570ldjx9gy6hrccp657zcjvli794l-systemd-238-dev
checking for references to /build in /nix/store/mz0570ldjx9gy6hrccp657zcjvli794l-systemd-238-dev...
/nix/store/ddnv9wxlq20j45jidqjyr3z6gyapn0w5-systemd-238
```
