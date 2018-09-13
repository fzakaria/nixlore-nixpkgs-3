From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-dovecot-exporter: 0.1.1 -> 0.1.3
Date: Thu, 13 Sep 2018 19:22:03 +0000
Message-ID: <46620.c421122425@nixpkgs.nixlore.dev>
In-Reply-To: <46620@nixpkgs.nixlore.dev>
References: <46620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46620#issuecomment-421122425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46620&attempt_id=d2674fc4-2eb8-448d-89fb-84ec45a70896)

Attempted: prometheus-dovecot-exporter

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/445plranscd8989q0vmckrc8sn8iy92p-dovecot_exporter-0.1.3-bin
shrinking /nix/store/445plranscd8989q0vmckrc8sn8iy92p-dovecot_exporter-0.1.3-bin/bin/dovecot_exporter
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/445plranscd8989q0vmckrc8sn8iy92p-dovecot_exporter-0.1.3-bin/bin
patching script interpreter paths in /nix/store/445plranscd8989q0vmckrc8sn8iy92p-dovecot_exporter-0.1.3-bin
checking for references to /build in /nix/store/445plranscd8989q0vmckrc8sn8iy92p-dovecot_exporter-0.1.3-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/445plranscd8989q0vmckrc8sn8iy92p-dovecot_exporter-0.1.3-bin
```
