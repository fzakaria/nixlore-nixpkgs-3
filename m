From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-vdagent: 0.17.0 -> 0.18.0
Date: Tue, 19 Jun 2018 04:53:53 +0000
Message-ID: <42204.c398273763@nixpkgs.nixlore.dev>
In-Reply-To: <42204@nixpkgs.nixlore.dev>
References: <42204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42204#issuecomment-398273763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42204&attempt_id=7cbd1cc8-eedc-41fa-a6d3-00ca672d05ad)

Attempted: spice-vdagent

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0
shrinking /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0/sbin/spice-vdagentd
shrinking /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0/bin/spice-vdagent
gzipping man pages under /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0/bin  /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0/sbin
patching script interpreter paths in /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0
checking for references to /build in /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0...
moving /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0/sbin/* to /nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0/bin
/nix/store/626m4dh8cfri91sqi5bdy76f7ya2p677-spice-vdagent-0.18.0
```
