From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.9.7
Date: Thu, 17 May 2018 17:04:26 +0000
Message-ID: <40512.c389938788@nixpkgs.nixlore.dev>
In-Reply-To: <40512@nixpkgs.nixlore.dev>
References: <40512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40512#issuecomment-389938788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40512&attempt_id=586b1d67-0c85-4453-8cfe-20326637b6b0)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9fdasgpanb6xm83d58vff1370lvrl8j0-kubernetes-1.9.7-man
checking for references to /build in /nix/store/9fdasgpanb6xm83d58vff1370lvrl8j0-kubernetes-1.9.7-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/gxrzczrj5k46l8w5bp8kzppkryymfsxn-kubernetes-1.9.7-pause
shrinking /nix/store/gxrzczrj5k46l8w5bp8kzppkryymfsxn-kubernetes-1.9.7-pause/bin/pause
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gxrzczrj5k46l8w5bp8kzppkryymfsxn-kubernetes-1.9.7-pause/bin
patching script interpreter paths in /nix/store/gxrzczrj5k46l8w5bp8kzppkryymfsxn-kubernetes-1.9.7-pause
checking for references to /build in /nix/store/gxrzczrj5k46l8w5bp8kzppkryymfsxn-kubernetes-1.9.7-pause...
/nix/store/3fd95vx60x56x2grwhh0cy99ky7qk1pf-kubernetes-1.9.7
```
