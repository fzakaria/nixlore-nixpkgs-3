From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2: 2.0.11 -> 2.0.12
Date: Thu, 28 Jun 2018 02:51:04 +0000
Message-ID: <42700.c400894269@nixpkgs.nixlore.dev>
In-Reply-To: <42700@nixpkgs.nixlore.dev>
References: <42700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42700#issuecomment-400894269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42700&attempt_id=7118268a-8636-4a8f-9da4-5bdfa0ed76cd)

Attempted: iperf2

Partial log (click to expand)
```
make[1]: Leaving directory '/build/iperf-2.0.12'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c7p3b3b353pssma0cg1wg78pfs6x2is3-iperf-2.0.12
shrinking /nix/store/c7p3b3b353pssma0cg1wg78pfs6x2is3-iperf-2.0.12/bin/iperf
gzipping man pages under /nix/store/c7p3b3b353pssma0cg1wg78pfs6x2is3-iperf-2.0.12/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7p3b3b353pssma0cg1wg78pfs6x2is3-iperf-2.0.12/bin
patching script interpreter paths in /nix/store/c7p3b3b353pssma0cg1wg78pfs6x2is3-iperf-2.0.12
checking for references to /build in /nix/store/c7p3b3b353pssma0cg1wg78pfs6x2is3-iperf-2.0.12...
/nix/store/c7p3b3b353pssma0cg1wg78pfs6x2is3-iperf-2.0.12
```
