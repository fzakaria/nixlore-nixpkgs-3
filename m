From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (18.09) postgresql: Enable systemd integration for 9.6+
Date: Tue, 27 Nov 2018 19:56:43 +0000
Message-ID: <51137.c442195271@nixpkgs.nixlore.dev>
In-Reply-To: <51137@nixpkgs.nixlore.dev>
References: <51137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51137#issuecomment-442195271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51137&attempt_id=0082c3e5-b162-4a6a-b7fc-941dd5ef405e)

Attempted: postgresql

Partial log (click to expand)
```
checking for references to /build in /nix/store/zjblfjq4ahny6z4f381yj47wj21m66is-postgresql-9.6.11-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/m957aaykjwynk1fzy1l61qnijx2z706d-postgresql-9.6.11-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m957aaykjwynk1fzy1l61qnijx2z706d-postgresql-9.6.11-doc
checking for references to /build in /nix/store/m957aaykjwynk1fzy1l61qnijx2z706d-postgresql-9.6.11-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/icljqdhh6z4d4icx7mzlw0zq7r7jhm9p-postgresql-9.6.11-man
gzipping man pages under /nix/store/icljqdhh6z4d4icx7mzlw0zq7r7jhm9p-postgresql-9.6.11-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/icljqdhh6z4d4icx7mzlw0zq7r7jhm9p-postgresql-9.6.11-man
checking for references to /build in /nix/store/icljqdhh6z4d4icx7mzlw0zq7r7jhm9p-postgresql-9.6.11-man...
```
