From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaTools: 1.1.6 -> 1.1.7
Date: Sat, 27 Oct 2018 11:24:41 +0000
Message-ID: <49236.c433612317@nixpkgs.nixlore.dev>
In-Reply-To: <49236@nixpkgs.nixlore.dev>
References: <49236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49236#issuecomment-433612317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49236&attempt_id=e8e68b9a-647b-4434-9afb-4cc5ed472939)

Attempted: alsaTools

Partial log (click to expand)
```
gzipping man pages under /nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/lib  /nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/bin  /nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/sbin
patching script interpreter paths in /nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7
/nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/bin/init_live: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/bin/init_audigy: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/bin/init_audigy_eq10: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/sbin/ld10k1d: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7...
moving /nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/sbin/* to /nix/store/rh3llylvpjyfqd6vn8f56p43jvr6vbnx-alsa-tools-1.1.7/bin
```
