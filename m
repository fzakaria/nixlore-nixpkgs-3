From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.98 -> 1.0.99
Date: Mon, 21 May 2018 03:33:46 +0000
Message-ID: <40863.c390544252@nixpkgs.nixlore.dev>
In-Reply-To: <40863@nixpkgs.nixlore.dev>
References: <40863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40863#issuecomment-390544252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40863&attempt_id=ca1afa43-4b5d-4b7a-9a24-9d5c7559b36a)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl"
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/qgki7xkq69fz0yrr3chfvpgp7xz1199v-gnumake-4.2.1/bin/make -f"
checking for references to /build in /nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99...
/nix/store/lxb7z9sjrrz8xck5z208s588ghnqqwxs-debootstrap-1.0.99
```
