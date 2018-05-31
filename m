From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2: 2.0.10 -> 2.0.11
Date: Thu, 31 May 2018 01:39:16 +0000
Message-ID: <41292.c393374029@nixpkgs.nixlore.dev>
In-Reply-To: <41292@nixpkgs.nixlore.dev>
References: <41292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41292#issuecomment-393374029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41292&attempt_id=548750b9-71e2-4a12-9a5e-9d4641562e21)

Attempted: iperf2

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-iperf-2.0.11.drv-0/iperf-2.0.11'
make[1]: Leaving directory '/private/tmp/nix-build-iperf-2.0.11.drv-0/iperf-2.0.11'
post-installation fixup
gzipping man pages under /nix/store/xd40y0zyvsg37fjfdzyjlkpmq6qqcz2r-iperf-2.0.11/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xd40y0zyvsg37fjfdzyjlkpmq6qqcz2r-iperf-2.0.11/bin
patching script interpreter paths in /nix/store/xd40y0zyvsg37fjfdzyjlkpmq6qqcz2r-iperf-2.0.11
/nix/store/xd40y0zyvsg37fjfdzyjlkpmq6qqcz2r-iperf-2.0.11
```
