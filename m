From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procdump: init at 1.0.1
Date: Thu, 15 Nov 2018 23:18:25 +0000
Message-ID: <50435.c439225542@nixpkgs.nixlore.dev>
In-Reply-To: <50435@nixpkgs.nixlore.dev>
References: <50435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50435#issuecomment-439225542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50435&attempt_id=179419f3-dd60-4bd1-b934-bf89dcda0efd)

Attempted: procdump

Partial log (click to expand)
```
cp procdump.1 /nix/store/jlnwnki4mzpsg5jnf7civ8kfmz6lzkv6-procdump-1.0.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jlnwnki4mzpsg5jnf7civ8kfmz6lzkv6-procdump-1.0.1
shrinking /nix/store/jlnwnki4mzpsg5jnf7civ8kfmz6lzkv6-procdump-1.0.1/bin/procdump
gzipping man pages under /nix/store/jlnwnki4mzpsg5jnf7civ8kfmz6lzkv6-procdump-1.0.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlnwnki4mzpsg5jnf7civ8kfmz6lzkv6-procdump-1.0.1/bin
patching script interpreter paths in /nix/store/jlnwnki4mzpsg5jnf7civ8kfmz6lzkv6-procdump-1.0.1
checking for references to /build in /nix/store/jlnwnki4mzpsg5jnf7civ8kfmz6lzkv6-procdump-1.0.1...
/nix/store/jlnwnki4mzpsg5jnf7civ8kfmz6lzkv6-procdump-1.0.1
```
