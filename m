From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitetris: init at 0.57.2
Date: Mon, 27 Aug 2018 18:27:25 +0000
Message-ID: <45672.c416321750@nixpkgs.nixlore.dev>
In-Reply-To: <45672@nixpkgs.nixlore.dev>
References: <45672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45672#issuecomment-416321750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45672&attempt_id=c0631eaa-61b2-49cb-940c-2b30c915e59a)

Attempted: vitetris

Partial log (click to expand)
```
if [ -n "" ]; then \
  install -d /nix/store/1mcjhd293kqa316xcpwmhws8f7jkqh3f-vitetris-0.57.2/share/allegro && \
  install -m644 pc8x16.fnt /nix/store/1mcjhd293kqa316xcpwmhws8f7jkqh3f-vitetris-0.57.2/share/allegro; fi
Done.
You may also wish to create the system-wide highscore file
with "make install-hiscores".
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1mcjhd293kqa316xcpwmhws8f7jkqh3f-vitetris-0.57.2/bin
patching script interpreter paths in /nix/store/1mcjhd293kqa316xcpwmhws8f7jkqh3f-vitetris-0.57.2
```
