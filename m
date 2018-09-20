From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm_gtk_greeter: 2.0.5 -> 2.0.6
Date: Thu, 20 Sep 2018 17:50:16 +0000
Message-ID: <47021.c423274363@nixpkgs.nixlore.dev>
In-Reply-To: <47021@nixpkgs.nixlore.dev>
References: <47021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47021#issuecomment-423274363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47021&attempt_id=17bae995-2301-49a8-b6a0-0cca73054980)

Attempted: lightdm_gtk_greeter

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/76kp5x2wflg33cskn7v6a994fb8xnp9j-lightdm-gtk-greeter-2.0.6
shrinking /nix/store/76kp5x2wflg33cskn7v6a994fb8xnp9j-lightdm-gtk-greeter-2.0.6/sbin/.lightdm-gtk-greeter-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/76kp5x2wflg33cskn7v6a994fb8xnp9j-lightdm-gtk-greeter-2.0.6/sbin
patching script interpreter paths in /nix/store/76kp5x2wflg33cskn7v6a994fb8xnp9j-lightdm-gtk-greeter-2.0.6
checking for references to /build in /nix/store/76kp5x2wflg33cskn7v6a994fb8xnp9j-lightdm-gtk-greeter-2.0.6...
moving /nix/store/76kp5x2wflg33cskn7v6a994fb8xnp9j-lightdm-gtk-greeter-2.0.6/sbin/* to /nix/store/76kp5x2wflg33cskn7v6a994fb8xnp9j-lightdm-gtk-greeter-2.0.6/bin
/nix/store/76kp5x2wflg33cskn7v6a994fb8xnp9j-lightdm-gtk-greeter-2.0.6
```
