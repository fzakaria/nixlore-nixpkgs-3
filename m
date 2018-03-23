From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.14.0 -> 1.14.92
Date: Fri, 23 Mar 2018 06:26:13 +0000
Message-ID: <37687.c375557394@nixpkgs.nixlore.dev>
In-Reply-To: <37687@nixpkgs.nixlore.dev>
References: <37687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37687#issuecomment-375557394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37687&attempt_id=45e04b82-0dac-41ec-a0cf-8e8aba64d8ba)

Attempted: wayland

Partial log (click to expand)
```
shrinking /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92/bin/wayland-scanner
shrinking /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92/lib/libwayland-egl.so.1.0.0
shrinking /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92/lib/libwayland-cursor.so.0.0.0
shrinking /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92/lib/libwayland-client.so.0.3.0
shrinking /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92/lib/libwayland-server.so.0.1.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92/lib  /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92/bin
patching script interpreter paths in /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92
checking for references to /build in /nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92...
/nix/store/sx40g6y6ajajhqjwhhfd3wfm4girlphv-wayland-1.14.92
```
