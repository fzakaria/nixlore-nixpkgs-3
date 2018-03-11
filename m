From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-color-manager: init at 3.26.0
Date: Sun, 11 Mar 2018 23:53:19 +0000
Message-ID: <36728.c372161085@nixpkgs.nixlore.dev>
In-Reply-To: <36728@nixpkgs.nixlore.dev>
References: <36728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36728#issuecomment-372161085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36728&attempt_id=45e3eeb4-65cc-499a-97d0-35ff116c3bb4)

Attempted: gnome3.gnome-control-center

Partial log (click to expand)
```
Wrapping program /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2/libexec/gnome-control-center-search-provider
shrinking RPATHs of ELF executables and libraries in /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2
shrinking /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2/libexec/.cc-remote-login-helper-wrapped
shrinking /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2/libexec/.gnome-control-center-search-provider-wrapped
shrinking /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2/bin/.gnome-control-center-wrapped
gzipping man pages under /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2/libexec  /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2/bin
patching script interpreter paths in /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2
checking for references to /build in /nix/store/bmwkzl52g8s5r21nqgfg2in8jkhnjjjj-gnome-control-center-3.26.2...
```
