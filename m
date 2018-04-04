From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-shell: init at 0.0.1
Date: Wed, 04 Apr 2018 16:10:42 +0000
Message-ID: <38433.c378656807@nixpkgs.nixlore.dev>
In-Reply-To: <38433@nixpkgs.nixlore.dev>
References: <38433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38433#issuecomment-378656807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38433&attempt_id=be186c17-1c7b-4709-ab9b-049618a935ef)

Attempted: nixos-shell

Partial log (click to expand)
```

install -D bin/nixos-shell /nix/store/pv9lwbwsxydilbp5ha9s0s4c32h3h206-nixos-shell-0.0.1/bin/nixos-shell
install -D share/nixos-shell/nixos-shell.nix /nix/store/pv9lwbwsxydilbp5ha9s0s4c32h3h206-nixos-shell-0.0.1/share/nixos-shell/nixos-shell.nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pv9lwbwsxydilbp5ha9s0s4c32h3h206-nixos-shell-0.0.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pv9lwbwsxydilbp5ha9s0s4c32h3h206-nixos-shell-0.0.1/bin
patching script interpreter paths in /nix/store/pv9lwbwsxydilbp5ha9s0s4c32h3h206-nixos-shell-0.0.1
/nix/store/pv9lwbwsxydilbp5ha9s0s4c32h3h206-nixos-shell-0.0.1/bin/nixos-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-nixos-shell-0.0.1.drv-0 in /nix/store/pv9lwbwsxydilbp5ha9s0s4c32h3h206-nixos-shell-0.0.1...
```
