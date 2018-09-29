From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: 0.99.7 -> 0.99.8
Date: Sat, 29 Sep 2018 16:17:30 +0000
Message-ID: <47527.c425656817@nixpkgs.nixlore.dev>
In-Reply-To: <47527@nixpkgs.nixlore.dev>
References: <47527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47527#issuecomment-425656817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47527&attempt_id=db3a0096-59dc-4e18-bc00-2913b718d2ec)

Attempted: upower

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8
shrinking /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8/libexec/upowerd
shrinking /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8/bin/upower
shrinking /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8/lib/libupower-glib.so.3.0.1
gzipping man pages under /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8/lib  /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8/libexec  /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8/bin
patching script interpreter paths in /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8
checking for references to /build in /nix/store/g4hvjl8brq7nn20wiagxvj4y0f8p4dhi-upower-0.99.8...
```
