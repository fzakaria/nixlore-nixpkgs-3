From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.28.2 -> 0.29.0
Date: Sun, 22 Jul 2018 21:17:04 +0000
Message-ID: <43977.c406897372@nixpkgs.nixlore.dev>
In-Reply-To: <43977@nixpkgs.nixlore.dev>
References: <43977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43977#issuecomment-406897372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43977&attempt_id=7fea8f7f-130a-462b-8a03-9dae8cf9c4cd)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0
shrinking /nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0/bin/.mpv-wrapped
shrinking /nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0/lib/libmpv.so.1.101.0
gzipping man pages under /nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0/lib  /nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0
checking for references to /build in /nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0...
/nix/store/jsmwzykwch7cppc20fz20y5myw6njcvj-mpv-0.29.0
```
