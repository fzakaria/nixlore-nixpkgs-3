From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Mon, 29 Oct 2018 10:40:30 +0000
Message-ID: <48836.c433863695@nixpkgs.nixlore.dev>
In-Reply-To: <48836@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#issuecomment-433863695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48836&attempt_id=e669d28d-d572-4bfb-a09f-60974ba4c720)

Attempted: particl-core

Partial log (click to expand)
```
shrinking /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2/bin/test_particl
shrinking /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2/bin/particld
shrinking /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2/bin/particl-tx
shrinking /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2/lib/libparticlconsensus.so.0.0.0
gzipping man pages under /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2/lib  /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2/bin
patching script interpreter paths in /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2
checking for references to /build in /nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2...
/nix/store/i847275a950zp3i2l5x3vbmcmy4vf9i9-particl-core-0.17.0.2
```
