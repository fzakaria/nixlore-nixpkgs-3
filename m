From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bpftrace: init at unstable-2018-10-27
Date: Sat, 03 Nov 2018 10:39:05 +0000
Message-ID: <48496.c435577536@nixpkgs.nixlore.dev>
In-Reply-To: <48496@nixpkgs.nixlore.dev>
References: <48496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48496#issuecomment-435577536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48496&attempt_id=bf197436-a78f-4216-a34b-e756920f2ec3)

Attempted: linuxPackages_4_18.bpftrace

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27/man to /nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27
shrinking /nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27/bin/bpftrace
gzipping man pages under /nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27/bin
patching script interpreter paths in /nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27
checking for references to /build in /nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27...
/nix/store/4nk41xn28qbw3vg2jzdssd169yla1hvg-bpftrace-unstable-2018-10-27
```
