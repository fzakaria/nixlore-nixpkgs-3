From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Sun, 11 Nov 2018 03:27:48 +0000
Message-ID: <49685.c437640716@nixpkgs.nixlore.dev>
In-Reply-To: <49685@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#issuecomment-437640716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49685&attempt_id=511cf203-595b-4cf0-b390-98df2bac5611)

Attempted: brave

Partial log (click to expand)
```
shrinking /nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave/opt/brave.com/brave/brave
shrinking /nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave/opt/brave.com/brave/swiftshader/libGLESv2.so
shrinking /nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave/opt/brave.com/brave/swiftshader/libEGL.so
gzipping man pages under /nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave/bin
patching script interpreter paths in /nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave
/nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave/opt/brave.com/brave/cron/brave-browser: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave...
/nix/store/91n2ryszjzlclfwmrb0nidk3szzilbl8-brave
```
