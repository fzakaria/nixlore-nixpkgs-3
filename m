From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.9 -> 4.4.0
Date: Mon, 19 Nov 2018 01:32:56 +0000
Message-ID: <50654.c439746338@nixpkgs.nixlore.dev>
In-Reply-To: <50654@nixpkgs.nixlore.dev>
References: <50654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50654#issuecomment-439746338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50654&attempt_id=1ed884c4-f4e1-4b54-b03c-351fad013cf7)

Attempted: pulseeffects

Partial log (click to expand)
```
shrinking /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0/bin/.pulseeffects-wrapped
shrinking /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0/lib/gstreamer-1.0/libgstpeconvolver.so
shrinking /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0/lib/gstreamer-1.0/libgstpecrystalizer.so
shrinking /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0/lib/gstreamer-1.0/libgstpeautogain.so
shrinking /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0/lib/gstreamer-1.0/libgstpeadapter.so
/nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0/lib  /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0/bin
patching script interpreter paths in /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0
checking for references to /build in /nix/store/y1ymi8wrq7y0zwjying76mvkfbpklf2z-pulseeffects-4.4.0...
```
