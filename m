From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput-gestures: 2.32 -> 2.33
Date: Fri, 09 Mar 2018 06:25:03 +0000
Message-ID: <36608.c371725130@nixpkgs.nixlore.dev>
In-Reply-To: <36608@nixpkgs.nixlore.dev>
References: <36608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36608#issuecomment-371725130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36608&attempt_id=8c8c499d-6c61-48dc-84f2-4622cc1a6c4a)

Partial log (click to expand)
```
install: creating directory '/nix/store/axjjpwcbb3s56m0fk68y8w8vji56f2a5-libinput-gestures-2.33/share/doc/libinput-gestures'
'README.md' -> '/nix/store/axjjpwcbb3s56m0fk68y8w8vji56f2a5-libinput-gestures-2.33/share/doc/libinput-gestures/README.md'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/axjjpwcbb3s56m0fk68y8w8vji56f2a5-libinput-gestures-2.33
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/axjjpwcbb3s56m0fk68y8w8vji56f2a5-libinput-gestures-2.33/bin 
patching script interpreter paths in /nix/store/axjjpwcbb3s56m0fk68y8w8vji56f2a5-libinput-gestures-2.33
/nix/store/axjjpwcbb3s56m0fk68y8w8vji56f2a5-libinput-gestures-2.33/bin/libinput-gestures-setup: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-libinput-gestures-2.33.drv-0 in /nix/store/axjjpwcbb3s56m0fk68y8w8vji56f2a5-libinput-gestures-2.33...
/nix/store/axjjpwcbb3s56m0fk68y8w8vji56f2a5-libinput-gestures-2.33
```
