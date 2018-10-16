From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] radare2: 2.9.0 -> 3.0.0, fix to use deps we provide
Date: Tue, 16 Oct 2018 19:35:13 +0000
Message-ID: <48581.c430370553@nixpkgs.nixlore.dev>
In-Reply-To: <48581@nixpkgs.nixlore.dev>
References: <48581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48581#issuecomment-430370553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48581&attempt_id=5e78c5d2-596c-4420-9be6-fdd8e9ea514e)

Attempted: r2-for-cutter, radare2

Partial log (click to expand)
```
shrinking /nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0/bin/r2agent
shrinking /nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0/bin/rahash2
/nix/store/fck8hn8v64c19w7n5il1nvss9blx994k-radare2-2018-08-14
gzipping man pages under /nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0
stripping (with command strip and flags -S) in /nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0/lib  /nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0/bin
patching script interpreter paths in /nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0
/nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0ir3wnwcdl62la5fvria8229xwcwgh1i-radare2-3.0.0...
```
