From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irqbalance: 1.4.0 -> 1.5.0
Date: Fri, 09 Nov 2018 22:49:05 +0000
Message-ID: <50081.c437519645@nixpkgs.nixlore.dev>
In-Reply-To: <50081@nixpkgs.nixlore.dev>
References: <50081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50081#issuecomment-437519645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50081&attempt_id=64c63df2-d319-4431-ae97-a3b51c94c626)

Attempted: irqbalance

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0
shrinking /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0/sbin/irqbalance-ui
shrinking /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0/sbin/irqbalance
gzipping man pages under /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0/sbin
patching script interpreter paths in /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0
checking for references to /build in /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0...
moving /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0/sbin/* to /nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0/bin
/nix/store/2wa5vbldhjm5k42pc0z5yj9fcsz3p8i6-irqbalance-1.5.0
```
