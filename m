From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolf-shaper: init at 0.1.6
Date: Mon, 29 Oct 2018 23:45:25 +0000
Message-ID: <49087.c434121211@nixpkgs.nixlore.dev>
In-Reply-To: <49087@nixpkgs.nixlore.dev>
References: <49087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49087#issuecomment-434121211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49087&attempt_id=491dfa6d-9181-4ec3-9961-e0acf7402fc2)

Attempted: wolf-shaper

Partial log (click to expand)
```
shrinking /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6/lib/lv2/wolf-shaper.lv2/wolf-shaper_ui.so
shrinking /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6/lib/lv2/wolf-shaper.lv2/wolf-shaper_dsp.so
shrinking /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6/lib/dssi/wolf-shaper-dssi.so
shrinking /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6/lib/dssi/wolf-shaper-dssi/wolf-shaper-dssi_ui
shrinking /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6/lib/vst/wolf-shaper-vst.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6/lib  /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6/bin
patching script interpreter paths in /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6
checking for references to /build in /nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6...
/nix/store/r8ji5rkr88q8n2rdyi2bp3w84p1xhsgf-wolf-shaper-0.1.6
```
