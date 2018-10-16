From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.7.0 -> 3.7.1
Date: Tue, 16 Oct 2018 07:26:02 +0000
Message-ID: <48536.c430130139@nixpkgs.nixlore.dev>
In-Reply-To: <48536@nixpkgs.nixlore.dev>
References: <48536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48536#issuecomment-430130139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48536&attempt_id=a05ffb82-ad51-41d6-9011-ceb356d1ba83)

Attempted: clipgrab

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xdrsp9xwjwf8ravgcsn18q3c47vjlfgj-clipgrab-3.7.1
shrinking /nix/store/xdrsp9xwjwf8ravgcsn18q3c47vjlfgj-clipgrab-3.7.1/bin/clipgrab
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xdrsp9xwjwf8ravgcsn18q3c47vjlfgj-clipgrab-3.7.1/bin
patching script interpreter paths in /nix/store/xdrsp9xwjwf8ravgcsn18q3c47vjlfgj-clipgrab-3.7.1
checking for references to /build in /nix/store/xdrsp9xwjwf8ravgcsn18q3c47vjlfgj-clipgrab-3.7.1...
/nix/store/xdrsp9xwjwf8ravgcsn18q3c47vjlfgj-clipgrab-3.7.1
```
