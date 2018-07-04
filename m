From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf: 3.5 -> 3.6
Date: Wed, 04 Jul 2018 06:48:36 +0000
Message-ID: <43002.c402380657@nixpkgs.nixlore.dev>
In-Reply-To: <43002@nixpkgs.nixlore.dev>
References: <43002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43002#issuecomment-402380657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43002&attempt_id=85d8ce9f-1ac7-4f1b-831e-ff7070d1baf9)

Attempted: iperf

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-iperf-3.6.drv-0/iperf-3.6'
make[1]: Leaving directory '/private/tmp/nix-build-iperf-3.6.drv-0/iperf-3.6'
post-installation fixup
gzipping man pages under /nix/store/c5j7npyz8dmb2cz6smk1jpabgxgbyjc4-iperf-3.6/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5j7npyz8dmb2cz6smk1jpabgxgbyjc4-iperf-3.6/lib  /nix/store/c5j7npyz8dmb2cz6smk1jpabgxgbyjc4-iperf-3.6/bin
patching script interpreter paths in /nix/store/c5j7npyz8dmb2cz6smk1jpabgxgbyjc4-iperf-3.6
/nix/store/c5j7npyz8dmb2cz6smk1jpabgxgbyjc4-iperf-3.6
```
