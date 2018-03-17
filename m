From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack1: 0.124.1 -> 0.125.0
Date: Sat, 17 Mar 2018 01:21:57 +0000
Message-ID: <37203.c373883370@nixpkgs.nixlore.dev>
In-Reply-To: <37203@nixpkgs.nixlore.dev>
References: <37203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37203#issuecomment-373883370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37203&attempt_id=ba401c05-0518-493d-a922-fedaabcce1e8)

Attempted: jack1

Partial log (click to expand)
```
shrinking /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0/lib/jack/jack_alsa.so
shrinking /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0/lib/jack/jack_alsa_midi.so
shrinking /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0/lib/libjackserver.so.0.0.28
shrinking /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0/lib/libjack.so.0.0.28
gzipping man pages under /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0/lib  /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0/bin
patching script interpreter paths in /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0
checking for references to /build in /nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0...
/nix/store/sgq2aiifzpq0lpkfnx5vsyr7743xbalm-jack1-0.125.0
```
