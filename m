From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 1.7.5 -> 2.0.2
Date: Tue, 03 Apr 2018 11:49:27 +0000
Message-ID: <38382.c378222662@nixpkgs.nixlore.dev>
In-Reply-To: <38382@nixpkgs.nixlore.dev>
References: <38382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38382#issuecomment-378222662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38382&attempt_id=1ca9343a-71dc-45da-b7a1-ee5f700f2694)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2/sbin/veritysetup
shrinking /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2/sbin/cryptsetup
shrinking /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2/lib/libcryptsetup.so.12.2.0
gzipping man pages under /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2/lib  /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2/sbin
patching script interpreter paths in /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2
checking for references to /build in /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2...
moving /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2/sbin/* to /nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2/bin
/nix/store/gmrd9jyzwmkkjpllnmijxkvz0cypx5vw-cryptsetup-2.0.2
```
