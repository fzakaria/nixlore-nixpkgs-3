From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] procps-ng: 3.3.12 -> 3.3.15
Date: Thu, 31 May 2018 20:56:29 +0000
Message-ID: <41326.c393677249@nixpkgs.nixlore.dev>
In-Reply-To: <41326@nixpkgs.nixlore.dev>
References: <41326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41326#issuecomment-393677249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41326&attempt_id=f94354bd-a591-49d9-b048-136d317ae330)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/bin/watch
shrinking /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/bin/top
shrinking /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/sbin/sysctl
gzipping man pages under /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/lib  /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/bin  /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/sbin
patching script interpreter paths in /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15
checking for references to /build in /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15...
moving /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/sbin/* to /nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15/bin
/nix/store/r8gqxs96sf6xvssv28chxwh6jg9j2zmi-procps-3.3.15
```
