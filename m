From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Mon, 22 Oct 2018 21:50:15 +0000
Message-ID: <48829.c432002329@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#issuecomment-432002329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48829&attempt_id=5d0fdb1a-8f23-4db7-bce9-fb493cd68253)

Attempted: meson, systemd

The following builds were skipped because they don't evaluate on aarch64-linux: sway-beta

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/amvw6jhnb5l92ml3860lxrzbp6jmqr48-systemd-239-man
checking for references to /build in /nix/store/amvw6jhnb5l92ml3860lxrzbp6jmqr48-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/89nxx2g13m7v7bqmblzy4dpiq3rq1b8w-systemd-239-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/89nxx2g13m7v7bqmblzy4dpiq3rq1b8w-systemd-239-dev/lib
patching script interpreter paths in /nix/store/89nxx2g13m7v7bqmblzy4dpiq3rq1b8w-systemd-239-dev
checking for references to /build in /nix/store/89nxx2g13m7v7bqmblzy4dpiq3rq1b8w-systemd-239-dev...
/nix/store/s15c2hy95jiyf91yb90zqbga2az6zbln-meson-0.48.1
/nix/store/nah5gbw4zlh3yq5f97cjr9z7dwninwkm-systemd-239
```
