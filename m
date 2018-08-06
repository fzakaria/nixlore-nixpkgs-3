From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate-screensaver: 1.20.1 -> 1.21.0
Date: Mon, 06 Aug 2018 20:47:54 +0000
Message-ID: <44572.c410848048@nixpkgs.nixlore.dev>
In-Reply-To: <44572@nixpkgs.nixlore.dev>
References: <44572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44572#issuecomment-410848048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44572&attempt_id=81cec717-c23d-46ee-9ebf-38c739fd21c2)

Attempted: mate.mate-screensaver

Partial log (click to expand)
```
shrinking /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0/libexec/mate-screensaver/.popsquares-wrapped
shrinking /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0/libexec/mate-screensaver/.slideshow-wrapped
shrinking /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0/libexec/.mate-screensaver-gl-helper-wrapped
shrinking /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0/libexec/.mate-screensaver-dialog-wrapped
gzipping man pages under /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0/lib  /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0/libexec  /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0/bin
patching script interpreter paths in /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0
checking for references to /build in /nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0...
/nix/store/4pb81cky8qd618x0k2d1mvf1h5kasa69-mate-screensaver-1.21.0
```
