From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmark: init at 1.3.6
Date: Sun, 18 Mar 2018 11:02:38 +0000
Message-ID: <37211.c373989224@nixpkgs.nixlore.dev>
In-Reply-To: <37211@nixpkgs.nixlore.dev>
References: <37211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37211#issuecomment-373989224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37211&attempt_id=5b41918f-569e-4648-a6c0-9963e7ebf94f)

Attempted: mmark

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vlzmybnjrhx95lmbiwipchvkba1knwxa-mmark-1.3.6-bin/bin
patching script interpreter paths in /nix/store/vlzmybnjrhx95lmbiwipchvkba1knwxa-mmark-1.3.6-bin
checking for references to /build in /nix/store/vlzmybnjrhx95lmbiwipchvkba1knwxa-mmark-1.3.6-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/70szgac2n0kd327mzljgyam4hjnl0yng-mmark-1.3.6
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/70szgac2n0kd327mzljgyam4hjnl0yng-mmark-1.3.6
/nix/store/70szgac2n0kd327mzljgyam4hjnl0yng-mmark-1.3.6/share/go/src/github.com/miekg/mmark/.rel.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/70szgac2n0kd327mzljgyam4hjnl0yng-mmark-1.3.6...
/nix/store/vlzmybnjrhx95lmbiwipchvkba1knwxa-mmark-1.3.6-bin
```
