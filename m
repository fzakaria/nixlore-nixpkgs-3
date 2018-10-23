From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: 0.9.1 -> 0.9.4
Date: Tue, 23 Oct 2018 10:39:45 +0000
Message-ID: <48691.c432194705@nixpkgs.nixlore.dev>
In-Reply-To: <48691@nixpkgs.nixlore.dev>
References: <48691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48691#issuecomment-432194705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48691&attempt_id=e3693c6a-a98e-4840-8120-413fb289f570)

Attempted: dragonfly-reverb

Partial log (click to expand)
```
Writing DragonflyReverb_ui.ttl... done!
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xakypyn653ynwycgsw3px2rh49fhkcxx-dragonfly-reverb-0.9.4
shrinking /nix/store/xakypyn653ynwycgsw3px2rh49fhkcxx-dragonfly-reverb-0.9.4/lib/lv2/DragonflyReverb.lv2/DragonflyReverb_dsp.so
shrinking /nix/store/xakypyn653ynwycgsw3px2rh49fhkcxx-dragonfly-reverb-0.9.4/lib/lv2/DragonflyReverb.lv2/DragonflyReverb_ui.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xakypyn653ynwycgsw3px2rh49fhkcxx-dragonfly-reverb-0.9.4/lib
patching script interpreter paths in /nix/store/xakypyn653ynwycgsw3px2rh49fhkcxx-dragonfly-reverb-0.9.4
checking for references to /build in /nix/store/xakypyn653ynwycgsw3px2rh49fhkcxx-dragonfly-reverb-0.9.4...
```
