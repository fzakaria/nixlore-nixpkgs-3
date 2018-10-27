From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libversion: 2.6.0 -> 2.7.0
Date: Sat, 27 Oct 2018 11:46:14 +0000
Message-ID: <49244.c433613568@nixpkgs.nixlore.dev>
In-Reply-To: <49244@nixpkgs.nixlore.dev>
References: <49244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49244#issuecomment-433613568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49244&attempt_id=bc8656a5-a737-4e92-a4c6-5b8d6cfced61)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0/bin/version_compare
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0
shrinking /nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0/lib/libversion.so.0.1.0
shrinking /nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0/bin/version_compare
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0/lib  /nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0/bin
patching script interpreter paths in /nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0
checking for references to /build in /nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0...
/nix/store/gp0g5pn4rxm2qmq4ljwq8pwg3157a0wd-libversion-2.7.0
```
