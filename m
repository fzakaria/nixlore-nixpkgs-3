From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86_input_wacom: 0.35.0 -> 0.36.0
Date: Wed, 21 Mar 2018 14:08:48 +0000
Message-ID: <37567.c374949360@nixpkgs.nixlore.dev>
In-Reply-To: <37567@nixpkgs.nixlore.dev>
References: <37567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37567#issuecomment-374949360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37567&attempt_id=5fcf2ba9-9580-408a-aab6-b19a25006d51)

Attempted: xf86_input_wacom

Partial log (click to expand)
```
shrinking /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0/bin/isdv4-serial-inputattach
shrinking /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0/bin/isdv4-serial-debugger
shrinking /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0/bin/xsetwacom
shrinking /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0/lib/xorg/modules/input/wacom_drv.so
gzipping man pages under /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0/lib  /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0/bin
patching script interpreter paths in /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0
checking for references to /build in /nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0...
/nix/store/fj4qxqm6342fx5arg5z3rdj3xb2qksc6-xf86-input-wacom-0.36.0
```
