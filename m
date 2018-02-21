From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3: remove upstreamed patches and workarounds (musl)
Date: Wed, 21 Feb 2018 18:52:13 +0000
Message-ID: <35284.c367431004@nixpkgs.nixlore.dev>
In-Reply-To: <35284@nixpkgs.nixlore.dev>
References: <35284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35284#issuecomment-367431004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35284&attempt_id=235e32c2-3a27-449a-8fc3-d46e632ad483)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4
shrinking /nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4/bin/iperf3
shrinking /nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4/lib/libiperf.so.0.0.0
gzipping man pages under /nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4/lib  /nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4/bin
patching script interpreter paths in /nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4
checking for references to /build in /nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4...
/nix/store/a4jjd0bcq56ixhb2pw24l70ddhw2wybr-iperf-3.4
```
