From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Wrap with nix-env in PATH
Date: Wed, 28 Nov 2018 06:45:52 +0000
Message-ID: <51165.c442338228@nixpkgs.nixlore.dev>
In-Reply-To: <51165@nixpkgs.nixlore.dev>
References: <51165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51165#issuecomment-442338228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51165&attempt_id=b13cfa34-c053-4a90-ab1f-4126d2a16518)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/78m40pnrq49jdfwrv4kyay7qq6rl2s0q-nix-index-0.1.2
shrinking /nix/store/78m40pnrq49jdfwrv4kyay7qq6rl2s0q-nix-index-0.1.2/bin/.nix-index-wrapped
shrinking /nix/store/78m40pnrq49jdfwrv4kyay7qq6rl2s0q-nix-index-0.1.2/bin/nix-locate
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/78m40pnrq49jdfwrv4kyay7qq6rl2s0q-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/78m40pnrq49jdfwrv4kyay7qq6rl2s0q-nix-index-0.1.2
/nix/store/78m40pnrq49jdfwrv4kyay7qq6rl2s0q-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/78m40pnrq49jdfwrv4kyay7qq6rl2s0q-nix-index-0.1.2...
/nix/store/78m40pnrq49jdfwrv4kyay7qq6rl2s0q-nix-index-0.1.2
```
