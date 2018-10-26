From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Fri, 26 Oct 2018 17:15:27 +0000
Message-ID: <32175.c433480034@nixpkgs.nixlore.dev>
In-Reply-To: <32175@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#issuecomment-433480034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32175&attempt_id=947c6eda-5404-4217-aee4-44505ceb16dd)

Attempted: apt-dater

Partial log (click to expand)
```
gzipping man pages under /nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3/lib  /nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3/bin
patching script interpreter paths in /nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3
/nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3/bin/adsh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3/lib/apt-dater/ssh-addonce: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3/lib/apt-dater/pcre-less: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3/lib/apt-dater/tmux-hint: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3/lib/apt-dater/cmd: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8ckg7035ixkc9lakx3r52ikpmgcm1g0p-apt-dater-1.0.3...
```
