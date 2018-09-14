From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mlgmpidl: 1.2.6 -> 1.2.7
Date: Fri, 14 Sep 2018 06:26:59 +0000
Message-ID: <46640.c421244723@nixpkgs.nixlore.dev>
In-Reply-To: <46640@nixpkgs.nixlore.dev>
References: <46640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46640#issuecomment-421244723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46640&attempt_id=277efb84-6254-4adb-95cf-d1020b240e11)

Attempted: framac

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/lykl5mld9r8c2wwyhg1drkv1jmb5xvmi-frama-c-20180502/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lykl5mld9r8c2wwyhg1drkv1jmb5xvmi-frama-c-20180502/lib  /nix/store/lykl5mld9r8c2wwyhg1drkv1jmb5xvmi-frama-c-20180502/bin
patching script interpreter paths in /nix/store/lykl5mld9r8c2wwyhg1drkv1jmb5xvmi-frama-c-20180502
/nix/store/lykl5mld9r8c2wwyhg1drkv1jmb5xvmi-frama-c-20180502/bin/e-acsl-gcc.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh -e"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/lykl5mld9r8c2wwyhg1drkv1jmb5xvmi-frama-c-20180502/share/frama-c/analysis-scripts/parse-coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/lykl5mld9r8c2wwyhg1drkv1jmb5xvmi-frama-c-20180502/share/frama-c/analysis-scripts/cmd-dep.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/lykl5mld9r8c2wwyhg1drkv1jmb5xvmi-frama-c-20180502
```
