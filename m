From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alacritty: 2018-08-30 -> 0.2.0 (backport)
Date: Mon, 01 Oct 2018 11:14:28 +0000
Message-ID: <47592.c425871199@nixpkgs.nixlore.dev>
In-Reply-To: <47592@nixpkgs.nixlore.dev>
References: <47592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47592#issuecomment-425871199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47592&attempt_id=89ad7ea5-5331-4d01-ad48-09ba1bdf7715)

Attempted: alacritty

Partial log (click to expand)
```

installing
post-installation fixup
gzipping man pages under /nix/store/8ddr24djj97gm5rqv4v577p97y42xi19-alacritty-unstable-0.2.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ddr24djj97gm5rqv4v577p97y42xi19-alacritty-unstable-0.2.0/bin
patching script interpreter paths in /nix/store/8ddr24djj97gm5rqv4v577p97y42xi19-alacritty-unstable-0.2.0
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bzw5402c4095wmpvp9ff8hflgg6pysnq-alacritty-unstable-0.2.0-terminfo
/nix/store/8ddr24djj97gm5rqv4v577p97y42xi19-alacritty-unstable-0.2.0
```
