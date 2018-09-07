From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: 2.10.1 -> 2.10.2
Date: Fri, 07 Sep 2018 01:09:35 +0000
Message-ID: <46252.c419288824@nixpkgs.nixlore.dev>
In-Reply-To: <46252@nixpkgs.nixlore.dev>
References: <46252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46252#issuecomment-419288824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46252&attempt_id=6b29aec4-5f4d-439c-8560-5bfae0acf83c)

Attempted: lttng-ust

Partial log (click to expand)
```
shrinking /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2/lib/liblttng-ust-fd.so.0.0.0
shrinking /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2/lib/liblttng-ust-ctl.so.4.0.0
shrinking /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2/lib/liblttng-ust.so.0.0.0
shrinking /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2/lib/liblttng-ust-tracepoint.so.0.0.0
gzipping man pages under /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2/lib  /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2/bin
patching script interpreter paths in /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2
checking for references to /build in /nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2...
/nix/store/rn0lb0hp7765xi45f1i6fxm02ch2lyhp-lttng-ust-2.10.2
```
