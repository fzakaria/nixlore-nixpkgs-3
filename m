From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask-cors: 3.0.6 -> 3.0.7
Date: Sun, 18 Nov 2018 23:58:21 +0000
Message-ID: <50632.c439738051@nixpkgs.nixlore.dev>
In-Reply-To: <50632@nixpkgs.nixlore.dev>
References: <50632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50632#issuecomment-439738051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50632&attempt_id=af7d95c4-326c-4228-bb22-2e6731730e55)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bqa7px9m57ckx2rkddav82i1gsv7s348-FlexGet-2.16.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqa7px9m57ckx2rkddav82i1gsv7s348-FlexGet-2.16.2/lib  /nix/store/bqa7px9m57ckx2rkddav82i1gsv7s348-FlexGet-2.16.2/bin
patching script interpreter paths in /nix/store/bqa7px9m57ckx2rkddav82i1gsv7s348-FlexGet-2.16.2
checking for references to /build in /nix/store/bqa7px9m57ckx2rkddav82i1gsv7s348-FlexGet-2.16.2...
wrapping `/nix/store/bqa7px9m57ckx2rkddav82i1gsv7s348-FlexGet-2.16.2/bin/flexget'...
wrapping `/nix/store/bqa7px9m57ckx2rkddav82i1gsv7s348-FlexGet-2.16.2/bin/flexget-headless'...
pytestcachePhase
```
