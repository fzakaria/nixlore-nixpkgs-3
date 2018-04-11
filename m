From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 2.1.0 -> 2.2.1
Date: Wed, 11 Apr 2018 05:12:42 +0000
Message-ID: <38334.c380329369@nixpkgs.nixlore.dev>
In-Reply-To: <38334@nixpkgs.nixlore.dev>
References: <38334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38334#issuecomment-380329369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38334&attempt_id=b1453e58-21e7-4f5c-a611-5ea9f97c07e4)

Attempted: prometheus

Partial log (click to expand)
```
checking for references to /build in /nix/store/c3y35db94asn3nlka60ipsz4b59vwd55-prometheus-1.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/2g2mcvrrczn3mk2vw7waldchx2riisj0-prometheus-1.8.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2g2mcvrrczn3mk2vw7waldchx2riisj0-prometheus-1.8.1
/nix/store/2g2mcvrrczn3mk2vw7waldchx2riisj0-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/2g2mcvrrczn3mk2vw7waldchx2riisj0-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
/nix/store/2g2mcvrrczn3mk2vw7waldchx2riisj0-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2g2mcvrrczn3mk2vw7waldchx2riisj0-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/2g2mcvrrczn3mk2vw7waldchx2riisj0-prometheus-1.8.1...
/nix/store/c3y35db94asn3nlka60ipsz4b59vwd55-prometheus-1.8.1-bin
```
