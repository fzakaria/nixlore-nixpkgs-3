From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.5 -> 4.9.6
Date: Fri, 20 Apr 2018 05:54:02 +0000
Message-ID: <39188.c382986377@nixpkgs.nixlore.dev>
In-Reply-To: <39188@nixpkgs.nixlore.dev>
References: <39188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39188#issuecomment-382986377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39188&attempt_id=6712db9a-92dd-41b2-805c-191097d9e196)

Attempted: uftp

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfiw078wg0haf5gwyijbdczbxw6dgvav-uftp-4.9.6/bin
patching script interpreter paths in /nix/store/dfiw078wg0haf5gwyijbdczbxw6dgvav-uftp-4.9.6
checking for references to /build in /nix/store/dfiw078wg0haf5gwyijbdczbxw6dgvav-uftp-4.9.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/09qgac6l59wpya1wrv6zsl3qpgfnvnfa-uftp-4.9.6-man
gzipping man pages under /nix/store/09qgac6l59wpya1wrv6zsl3qpgfnvnfa-uftp-4.9.6-man/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/09qgac6l59wpya1wrv6zsl3qpgfnvnfa-uftp-4.9.6-man
checking for references to /build in /nix/store/09qgac6l59wpya1wrv6zsl3qpgfnvnfa-uftp-4.9.6-man...
/nix/store/dfiw078wg0haf5gwyijbdczbxw6dgvav-uftp-4.9.6
```
