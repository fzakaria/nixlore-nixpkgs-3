From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.34 -> 0.35
Date: Wed, 08 Aug 2018 07:17:40 +0000
Message-ID: <44675.c411310772@nixpkgs.nixlore.dev>
In-Reply-To: <44675@nixpkgs.nixlore.dev>
References: <44675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44675#issuecomment-411310772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44675&attempt_id=fc4cf4c2-8f14-47c3-811f-d5e1bf9eff3f)

Attempted: spice-gtk

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bgx4sbl95k5cakqjyc6y4xpkxjh4bx8v-spice-gtk-0.35/lib  /nix/store/bgx4sbl95k5cakqjyc6y4xpkxjh4bx8v-spice-gtk-0.35/bin
patching script interpreter paths in /nix/store/bgx4sbl95k5cakqjyc6y4xpkxjh4bx8v-spice-gtk-0.35
checking for references to /build in /nix/store/bgx4sbl95k5cakqjyc6y4xpkxjh4bx8v-spice-gtk-0.35...
shrinking RPATHs of ELF executables and libraries in /nix/store/kpig1wshv38jjxwpprlh77sxzsjykv1w-spice-gtk-0.35-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpig1wshv38jjxwpprlh77sxzsjykv1w-spice-gtk-0.35-dev/lib
patching script interpreter paths in /nix/store/kpig1wshv38jjxwpprlh77sxzsjykv1w-spice-gtk-0.35-dev
checking for references to /build in /nix/store/kpig1wshv38jjxwpprlh77sxzsjykv1w-spice-gtk-0.35-dev...
/nix/store/bgx4sbl95k5cakqjyc6y4xpkxjh4bx8v-spice-gtk-0.35
```
