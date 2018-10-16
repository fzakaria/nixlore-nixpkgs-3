From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.15.1 -> 2.16.2
Date: Tue, 16 Oct 2018 22:42:56 +0000
Message-ID: <48583.c430426743@nixpkgs.nixlore.dev>
In-Reply-To: <48583@nixpkgs.nixlore.dev>
References: <48583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48583#issuecomment-430426743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48583&attempt_id=cea75430-b9c0-4bc4-b807-0a382e7b3efd)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lsqnyxswhjf7dj0c4lp913c07y4c3wd1-FlexGet-2.16.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lsqnyxswhjf7dj0c4lp913c07y4c3wd1-FlexGet-2.16.2/lib  /nix/store/lsqnyxswhjf7dj0c4lp913c07y4c3wd1-FlexGet-2.16.2/bin
patching script interpreter paths in /nix/store/lsqnyxswhjf7dj0c4lp913c07y4c3wd1-FlexGet-2.16.2
checking for references to /build in /nix/store/lsqnyxswhjf7dj0c4lp913c07y4c3wd1-FlexGet-2.16.2...
wrapping `/nix/store/lsqnyxswhjf7dj0c4lp913c07y4c3wd1-FlexGet-2.16.2/bin/flexget'...
wrapping `/nix/store/lsqnyxswhjf7dj0c4lp913c07y4c3wd1-FlexGet-2.16.2/bin/flexget-headless'...
pytestcachePhase
```
