From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2: 2.0.11 -> 2.0.12
Date: Thu, 28 Jun 2018 02:51:17 +0000
Message-ID: <42700.c400894299@nixpkgs.nixlore.dev>
In-Reply-To: <42700@nixpkgs.nixlore.dev>
References: <42700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42700#issuecomment-400894299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42700&attempt_id=f99a8be1-1054-45bc-813e-0052647b0fac)

Attempted: iperf2

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-iperf-2.0.12.drv-0/iperf-2.0.12'
make[1]: Leaving directory '/private/tmp/nix-build-iperf-2.0.12.drv-0/iperf-2.0.12'
post-installation fixup
gzipping man pages under /nix/store/py9jrm7csbp2qwb3j6kxi5ai1vn89hpv-iperf-2.0.12/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/py9jrm7csbp2qwb3j6kxi5ai1vn89hpv-iperf-2.0.12/bin
patching script interpreter paths in /nix/store/py9jrm7csbp2qwb3j6kxi5ai1vn89hpv-iperf-2.0.12
/nix/store/py9jrm7csbp2qwb3j6kxi5ai1vn89hpv-iperf-2.0.12
```
