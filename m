From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm_gtk_greeter: 2.0.4 -> 2.0.5
Date: Fri, 23 Mar 2018 01:02:00 +0000
Message-ID: <37671.c375505907@nixpkgs.nixlore.dev>
In-Reply-To: <37671@nixpkgs.nixlore.dev>
References: <37671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37671#issuecomment-375505907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37671&attempt_id=21439412-dcd2-4e63-9d81-d3afb080533a)

Attempted: lightdm_gtk_greeter

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/30iindfa3rw502ckv34x4n6mg8g2lyml-lightdm-gtk-greeter-2.0.5
shrinking /nix/store/30iindfa3rw502ckv34x4n6mg8g2lyml-lightdm-gtk-greeter-2.0.5/sbin/.lightdm-gtk-greeter-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/30iindfa3rw502ckv34x4n6mg8g2lyml-lightdm-gtk-greeter-2.0.5/sbin
patching script interpreter paths in /nix/store/30iindfa3rw502ckv34x4n6mg8g2lyml-lightdm-gtk-greeter-2.0.5
checking for references to /build in /nix/store/30iindfa3rw502ckv34x4n6mg8g2lyml-lightdm-gtk-greeter-2.0.5...
moving /nix/store/30iindfa3rw502ckv34x4n6mg8g2lyml-lightdm-gtk-greeter-2.0.5/sbin/* to /nix/store/30iindfa3rw502ckv34x4n6mg8g2lyml-lightdm-gtk-greeter-2.0.5/bin
/nix/store/30iindfa3rw502ckv34x4n6mg8g2lyml-lightdm-gtk-greeter-2.0.5
```
