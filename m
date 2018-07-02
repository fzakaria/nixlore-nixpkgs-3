From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Mon, 02 Jul 2018 20:48:21 +0000
Message-ID: <42308.c401930202@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401930202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=952feb15-e042-4f2f-958b-3c4ad7f750ec)

Attempted: faba-icon-theme, moka-icon-theme

Partial log (click to expand)
```
Installing subdir /build/source/Moka to /nix/store/wnq3k3h1bvxpfpb4m19ckhsav4lgxzyj-moka-icon-theme-5.4.0/share/icons/Moka
Running custom install script '/build/source/meson/post_install.py'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wnq3k3h1bvxpfpb4m19ckhsav4lgxzyj-moka-icon-theme-5.4.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wnq3k3h1bvxpfpb4m19ckhsav4lgxzyj-moka-icon-theme-5.4.0
checking for references to /build in /nix/store/wnq3k3h1bvxpfpb4m19ckhsav4lgxzyj-moka-icon-theme-5.4.0...
/nix/store/hwb8zsl4vpyd6bi2nyhm90l7707d93k7-faba-icon-theme-4.3
/nix/store/wnq3k3h1bvxpfpb4m19ckhsav4lgxzyj-moka-icon-theme-5.4.0
```
