From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.m17n: 1.3.4 -> 1.4.1
Date: Sat, 10 Nov 2018 00:03:13 +0000
Message-ID: <50089.c437532904@nixpkgs.nixlore.dev>
In-Reply-To: <50089@nixpkgs.nixlore.dev>
References: <50089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50089#issuecomment-437532904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50089&attempt_id=d7c229e9-dc66-4bb1-9302-da7248455f0f)

Attempted: ibus-engines.m17n

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4g23yz4viyvpnnrpd2filgasqnl9sak2-ibus-m17n-1.4.1
shrinking /nix/store/4g23yz4viyvpnnrpd2filgasqnl9sak2-ibus-m17n-1.4.1/libexec/ibus-engine-m17n
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4g23yz4viyvpnnrpd2filgasqnl9sak2-ibus-m17n-1.4.1/libexec
patching script interpreter paths in /nix/store/4g23yz4viyvpnnrpd2filgasqnl9sak2-ibus-m17n-1.4.1
checking for references to /build in /nix/store/4g23yz4viyvpnnrpd2filgasqnl9sak2-ibus-m17n-1.4.1...
/nix/store/4g23yz4viyvpnnrpd2filgasqnl9sak2-ibus-m17n-1.4.1
```
