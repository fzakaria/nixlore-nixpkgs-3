From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backports: onboard: fix missing typelibs
Date: Sat, 28 Jul 2018 04:34:00 +0000
Message-ID: <44169.c408581950@nixpkgs.nixlore.dev>
In-Reply-To: <44169@nixpkgs.nixlore.dev>
References: <44169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44169#issuecomment-408581950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44169&attempt_id=9a300e98-a2bb-4196-b93b-cd8b8fa7c9ac)

Attempted: onboard

Partial log (click to expand)
```
gzipping man pages under /nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1/lib  /nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1/bin
patching script interpreter paths in /nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1
checking for references to /build in /nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1...
Wrapping program /nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1/bin/onboard
Wrapping program /nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1/bin/onboard-settings
wrapping `/nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1/bin/.onboard-settings-wrapped'...
wrapping `/nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1/bin/.onboard-wrapped'...
/nix/store/1i33cyw2vvvlhkkadc0dj7v62kzk9psm-onboard-1.4.1
```
