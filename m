From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 18:02:34 +0000
Message-ID: <48829.c432355589@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#issuecomment-432355589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48829&attempt_id=1b67c7d6-6b5b-4162-a8a8-3ade8577f1a7)

Attempted: sway, sway-beta

Partial log (click to expand)
```
shrinking /nix/store/fbhnl0x36b3ihb6k7i2jwxdpxm87n36d-sway-1.0-beta.1/bin/swaybg
shrinking /nix/store/fbhnl0x36b3ihb6k7i2jwxdpxm87n36d-sway-1.0-beta.1/bin/swaymsg
shrinking /nix/store/fbhnl0x36b3ihb6k7i2jwxdpxm87n36d-sway-1.0-beta.1/bin/sway
gzipping man pages under /nix/store/fbhnl0x36b3ihb6k7i2jwxdpxm87n36d-sway-1.0-beta.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fbhnl0x36b3ihb6k7i2jwxdpxm87n36d-sway-1.0-beta.1/bin
patching script interpreter paths in /nix/store/fbhnl0x36b3ihb6k7i2jwxdpxm87n36d-sway-1.0-beta.1
checking for references to /build in /nix/store/fbhnl0x36b3ihb6k7i2jwxdpxm87n36d-sway-1.0-beta.1...
/nix/store/azvrlcrb834m5n44minhbszp6mcz49x5-sway-0.15.2
/nix/store/fbhnl0x36b3ihb6k7i2jwxdpxm87n36d-sway-1.0-beta.1
```
