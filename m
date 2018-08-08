From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] GNOME2 cleanup
Date: Wed, 08 Aug 2018 09:05:14 +0000
Message-ID: <44689.c411338764@nixpkgs.nixlore.dev>
In-Reply-To: <44689@nixpkgs.nixlore.dev>
References: <44689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44689#issuecomment-411338764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44689&attempt_id=0600f5c3-93de-4ab8-8a82-4911fbec8648)

Attempted: gnome3.gnome-applets, gnome3.gnome-desktop, gnome3.gnome-flashback, gnome3.gnome-panel, gnome3.gnome-terminal, gnome3.metacity, xmonad_log_applet, xmonad_log_applet_mate

Partial log (click to expand)
```
tar: rustc-1.27.0-src/src/vendor/libgit2-sys/libgit2/src/path.c: Cannot write: No space left on device
error (ignored): writing to file: No space left on device
error (ignored): writing to file: No space left on device
error (ignored): writing to file: No space left on device
error (ignored): writing to file: No space left on device
error (ignored): writing to file: No space left on device
error (ignored): writing to file: No space left on device
error (ignored): writing to file: No space left on device
error (ignored): writing to file: No space left on device
error: unexpected end-of-file
```
