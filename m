From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snmp-exporter: 0.9.0 -> 0.11.0
Date: Fri, 01 Jun 2018 15:28:50 +0000
Message-ID: <41363.c393916395@nixpkgs.nixlore.dev>
In-Reply-To: <41363@nixpkgs.nixlore.dev>
References: <41363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41363#issuecomment-393916395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41363&attempt_id=fbbd2156-8f53-4a0d-af52-4aaccac809ea)

Attempted: prometheus-snmp-exporter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0nvfkfnf4x8a94y5kfy47dr92b6cbcgi-snmp_exporter-0.11.0
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0nvfkfnf4x8a94y5kfy47dr92b6cbcgi-snmp_exporter-0.11.0
/nix/store/0nvfkfnf4x8a94y5kfy47dr92b6cbcgi-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/github.com/soniah/gosnmp/snmp_users.sh: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/0nvfkfnf4x8a94y5kfy47dr92b6cbcgi-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash -e"
/nix/store/0nvfkfnf4x8a94y5kfy47dr92b6cbcgi-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/0nvfkfnf4x8a94y5kfy47dr92b6cbcgi-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/0nvfkfnf4x8a94y5kfy47dr92b6cbcgi-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/0nvfkfnf4x8a94y5kfy47dr92b6cbcgi-snmp_exporter-0.11.0...
/nix/store/yr9iqkqwg7q8795r88wk39r6isik8h3a-snmp_exporter-0.11.0-bin
```
