From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alarm-clock-applet: fix build
Date: Fri, 10 Aug 2018 14:09:34 +0000
Message-ID: <44872.c412093778@nixpkgs.nixlore.dev>
In-Reply-To: <44872@nixpkgs.nixlore.dev>
References: <44872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44872#issuecomment-412093778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44872&attempt_id=a5a4fc88-f186-47aa-9a33-7675a7c607e6)

Attempted: alarm-clock-applet

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/vyw9i61kp75fzxj77i35p1si3m6f7k3a-alarm-clock-applet-0.3.4/bin/alarm-clock-applet
shrinking RPATHs of ELF executables and libraries in /nix/store/vyw9i61kp75fzxj77i35p1si3m6f7k3a-alarm-clock-applet-0.3.4
shrinking /nix/store/vyw9i61kp75fzxj77i35p1si3m6f7k3a-alarm-clock-applet-0.3.4/bin/.alarm-clock-applet-wrapped
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vyw9i61kp75fzxj77i35p1si3m6f7k3a-alarm-clock-applet-0.3.4/bin
patching script interpreter paths in /nix/store/vyw9i61kp75fzxj77i35p1si3m6f7k3a-alarm-clock-applet-0.3.4
checking for references to /build in /nix/store/vyw9i61kp75fzxj77i35p1si3m6f7k3a-alarm-clock-applet-0.3.4...
/nix/store/vyw9i61kp75fzxj77i35p1si3m6f7k3a-alarm-clock-applet-0.3.4
```
