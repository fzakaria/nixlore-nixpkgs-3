From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.108 -> 1.0.109
Date: Thu, 20 Sep 2018 23:53:52 +0000
Message-ID: <47079.c423370683@nixpkgs.nixlore.dev>
In-Reply-To: <47079@nixpkgs.nixlore.dev>
References: <47079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47079#issuecomment-423370683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47079&attempt_id=056fc8d0-a549-4889-890e-61a1a6f8c0de)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/ql3azyviwyc6w73h6prk1j2945skfapf-gnumake-4.2.1/bin/make -f"
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109...
/nix/store/0llrqfch5hlkz9v82rfbg4y9rvw8334m-debootstrap-1.0.109
```
