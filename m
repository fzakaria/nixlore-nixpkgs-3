From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] remove some format hardenings
Date: Tue, 29 May 2018 04:00:05 +0000
Message-ID: <41192.c392646259@nixpkgs.nixlore.dev>
In-Reply-To: <41192@nixpkgs.nixlore.dev>
References: <41192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41192#issuecomment-392646259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41192&attempt_id=b40bf411-9dd5-4e2d-97f0-bf5b94a8929f)

Attempted: linuxPackages.perf

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.ghc802

Partial log (click to expand)
```
/nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44/libexec/perf-core/scripts/perl/rw-by-file.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/0cicmg6kkz0r056kxhcfwgmf4wjr3ham-perl-5.24.3/bin/perl -w"
/nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44/libexec/perf-core/perf-with-kcore: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44/libexec/perf-core/perf-archive: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44/libexec/perf-core/tests/attr.py: interpreter directive changed from " /usr/bin/python" to "/nix/store/1xkxxrd2sd8q78icm687ac8si9miak45-python-2.7.15/bin/python"
checking for references to /build in /nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44...
moving /nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44/lib64/* to /nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/3wi0hsdx5yhqjm53nx5s6086ks5p4nz8-perf-linux-4.14.44-debug
patching script interpreter paths in /nix/store/3wi0hsdx5yhqjm53nx5s6086ks5p4nz8-perf-linux-4.14.44-debug
checking for references to /build in /nix/store/3wi0hsdx5yhqjm53nx5s6086ks5p4nz8-perf-linux-4.14.44-debug...
/nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44
```
