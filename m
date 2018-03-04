From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Sun, 04 Mar 2018 11:33:45 +0000
Message-ID: <36108.c370221876@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370221876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=a3ed5b34-52fa-467d-95c8-105eb1d8f4bf)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dblvc2ngj83nyq77b6m09aqqbdxdgq2y-appdaemon-3.0.0b3
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dblvc2ngj83nyq77b6m09aqqbdxdgq2y-appdaemon-3.0.0b3/lib  /nix/store/dblvc2ngj83nyq77b6m09aqqbdxdgq2y-appdaemon-3.0.0b3/bin 
patching script interpreter paths in /nix/store/dblvc2ngj83nyq77b6m09aqqbdxdgq2y-appdaemon-3.0.0b3
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /tmp/nix-build-appdaemon-3.0.0b3.drv-0 in /nix/store/dblvc2ngj83nyq77b6m09aqqbdxdgq2y-appdaemon-3.0.0b3...
wrapping `/nix/store/dblvc2ngj83nyq77b6m09aqqbdxdgq2y-appdaemon-3.0.0b3/bin/appdaemon'...
```
