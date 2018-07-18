From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.10.0 -> 1.10.1
Date: Wed, 18 Jul 2018 17:57:38 +0000
Message-ID: <43751.c406020295@nixpkgs.nixlore.dev>
In-Reply-To: <43751@nixpkgs.nixlore.dev>
References: <43751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43751#issuecomment-406020295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43751&attempt_id=5e541ea6-5f0f-43fd-ad5b-2e5615552ada)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1/bin/mutt
gzipping man pages under /nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1/bin
patching script interpreter paths in /nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1
/nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/pngyllkbhkjvbkmwg1k6nhf1mx9775w6-perl-5.24.4/bin/perl -w"
/nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1...
/nix/store/wplkzl26ghzxw1v69a2xp2d8xna5pi87-mutt-1.10.1
```
