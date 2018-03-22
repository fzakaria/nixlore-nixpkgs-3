From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamripper: Enable darwin build
Date: Thu, 22 Mar 2018 20:36:23 +0000
Message-ID: <37644.c375448917@nixpkgs.nixlore.dev>
In-Reply-To: <37644@nixpkgs.nixlore.dev>
References: <37644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37644#issuecomment-375448917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37644&attempt_id=0d29b8ce-bd33-4351-8fe3-144e5856452d)

Attempted: streamripper

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d4pqk6bzhaxl0zwwgbw0ad6bqa7wrdg0-streamripper-1.64.6
shrinking /nix/store/d4pqk6bzhaxl0zwwgbw0ad6bqa7wrdg0-streamripper-1.64.6/bin/streamripper
gzipping man pages under /nix/store/d4pqk6bzhaxl0zwwgbw0ad6bqa7wrdg0-streamripper-1.64.6/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d4pqk6bzhaxl0zwwgbw0ad6bqa7wrdg0-streamripper-1.64.6/bin
patching script interpreter paths in /nix/store/d4pqk6bzhaxl0zwwgbw0ad6bqa7wrdg0-streamripper-1.64.6
checking for references to /tmp/nix-build-streamripper-1.64.6.drv-0 in /nix/store/d4pqk6bzhaxl0zwwgbw0ad6bqa7wrdg0-streamripper-1.64.6...
/nix/store/d4pqk6bzhaxl0zwwgbw0ad6bqa7wrdg0-streamripper-1.64.6
```
