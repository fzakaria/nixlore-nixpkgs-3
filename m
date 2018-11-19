From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-session-ui: 4.6.1 -> 4.6.2
Date: Mon, 19 Nov 2018 21:05:17 +0000
Message-ID: <50784.c440041281@nixpkgs.nixlore.dev>
In-Reply-To: <50784@nixpkgs.nixlore.dev>
References: <50784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50784#issuecomment-440041281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50784&attempt_id=00af392f-3a92-498c-869d-980e75d75147)

Attempted: deepin.dde-session-ui

Partial log (click to expand)
```
shrinking /nix/store/vinc7570wy30xp25372z9lprj8kk6b9l-dde-session-ui-4.6.2/bin/lightdm-deepin-greeter
shrinking /nix/store/vinc7570wy30xp25372z9lprj8kk6b9l-dde-session-ui-4.6.2/bin/dde-lock
shrinking /nix/store/vinc7570wy30xp25372z9lprj8kk6b9l-dde-session-ui-4.6.2/bin/dde-shutdown
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vinc7570wy30xp25372z9lprj8kk6b9l-dde-session-ui-4.6.2/lib  /nix/store/vinc7570wy30xp25372z9lprj8kk6b9l-dde-session-ui-4.6.2/bin
patching script interpreter paths in /nix/store/vinc7570wy30xp25372z9lprj8kk6b9l-dde-session-ui-4.6.2
checking for references to /build in /nix/store/vinc7570wy30xp25372z9lprj8kk6b9l-dde-session-ui-4.6.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/vinc7570wy30xp25372z9lprj8kk6b9l-dde-session-ui-4.6.2
```
