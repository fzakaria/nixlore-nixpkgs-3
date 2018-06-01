From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snmp-exporter: 0.9.0 -> 0.11.0
Date: Fri, 01 Jun 2018 15:29:22 +0000
Message-ID: <41363.c393916564@nixpkgs.nixlore.dev>
In-Reply-To: <41363@nixpkgs.nixlore.dev>
References: <41363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41363#issuecomment-393916564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41363&attempt_id=10841745-8c61-428f-8b4c-9438e0594e08)

Attempted: prometheus-snmp-exporter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5wp6c8q5vknpgibiq9xf829dv1pwz8jf-snmp_exporter-0.11.0
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5wp6c8q5vknpgibiq9xf829dv1pwz8jf-snmp_exporter-0.11.0
/nix/store/5wp6c8q5vknpgibiq9xf829dv1pwz8jf-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash -e"
/nix/store/5wp6c8q5vknpgibiq9xf829dv1pwz8jf-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/5wp6c8q5vknpgibiq9xf829dv1pwz8jf-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/github.com/soniah/gosnmp/snmp_users.sh: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/5wp6c8q5vknpgibiq9xf829dv1pwz8jf-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/5wp6c8q5vknpgibiq9xf829dv1pwz8jf-snmp_exporter-0.11.0/share/go/src/github.com/prometheus/snmp_exporter/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5wp6c8q5vknpgibiq9xf829dv1pwz8jf-snmp_exporter-0.11.0...
/nix/store/qa18mw8sqdbv4gns2dlc7k18zgr7h0gg-snmp_exporter-0.11.0-bin
```
