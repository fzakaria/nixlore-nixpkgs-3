From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Sat, 12 May 2018 20:35:32 +0000
Message-ID: <39514.c388581226@nixpkgs.nixlore.dev>
In-Reply-To: <39514@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#issuecomment-388581226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39514&attempt_id=4d67a62d-9167-4691-a833-616599fb1a6d)

Attempted: geant4.v10_0_2, geant4.v10_4_1, soxt

Partial log (click to expand)
```
shrinking /nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1/lib/libG4vis_management.so
shrinking /nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1/lib/libG4modeling.so
shrinking /nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1/lib/libG4OpenGL.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1/lib  /nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1/bin
patching script interpreter paths in /nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1
/nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1/share/Geant4-10.4.1/geant4make/geant4make.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1/bin/geant4.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1/bin/geant4-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ddihxip4cpjkacn5cdpfd89s6plfrmai-geant4-10.4.1...
```
