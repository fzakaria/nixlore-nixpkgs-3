From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alarm-clock-applet: fix build
Date: Fri, 10 Aug 2018 13:30:48 +0000
Message-ID: <44872.c412082729@nixpkgs.nixlore.dev>
In-Reply-To: <44872@nixpkgs.nixlore.dev>
References: <44872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44872#issuecomment-412082729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44872&attempt_id=1217789c-5178-44d3-b71f-e81d90a3d83c)

Attempted: alarm-clock-applet

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/7vma1wh07c38ywsi005zl6s7j0l0ngfd-alarm-clock-applet-0.3.4/bin/alarm-clock-applet
shrinking RPATHs of ELF executables and libraries in /nix/store/7vma1wh07c38ywsi005zl6s7j0l0ngfd-alarm-clock-applet-0.3.4
shrinking /nix/store/7vma1wh07c38ywsi005zl6s7j0l0ngfd-alarm-clock-applet-0.3.4/bin/.alarm-clock-applet-wrapped
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vma1wh07c38ywsi005zl6s7j0l0ngfd-alarm-clock-applet-0.3.4/bin 
patching script interpreter paths in /nix/store/7vma1wh07c38ywsi005zl6s7j0l0ngfd-alarm-clock-applet-0.3.4
checking for references to /tmp/nix-build-alarm-clock-applet-0.3.4.drv-0 in /nix/store/7vma1wh07c38ywsi005zl6s7j0l0ngfd-alarm-clock-applet-0.3.4...
```
