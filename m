From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkperf: init at 0.40.0
Date: Thu, 12 Jul 2018 22:52:53 +0000
Message-ID: <43443.c404675481@nixpkgs.nixlore.dev>
In-Reply-To: <43443@nixpkgs.nixlore.dev>
References: <43443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43443#issuecomment-404675481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43443&attempt_id=9bda0e14-f72b-4307-aef6-962fa2f15e80)

Attempted: gtkperf

Partial log (click to expand)
```
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 ./TODO /nix/store/gzm144rz1har9d91g88zqqpgpkqrqx7n-gtkperf-0.40.0/doc/gtkperf/TODO
make[2]: Leaving directory '/private/tmp/nix-build-gtkperf-0.40.0.drv-0/gtkperf'
make[1]: Leaving directory '/private/tmp/nix-build-gtkperf-0.40.0.drv-0/gtkperf'
glibPreFixupPhase
post-installation fixup
moving /nix/store/gzm144rz1har9d91g88zqqpgpkqrqx7n-gtkperf-0.40.0/doc to /nix/store/gzm144rz1har9d91g88zqqpgpkqrqx7n-gtkperf-0.40.0/share/doc
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzm144rz1har9d91g88zqqpgpkqrqx7n-gtkperf-0.40.0/bin
patching script interpreter paths in /nix/store/gzm144rz1har9d91g88zqqpgpkqrqx7n-gtkperf-0.40.0
/nix/store/gzm144rz1har9d91g88zqqpgpkqrqx7n-gtkperf-0.40.0
```
