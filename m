From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.100 -> 1.0.101
Date: Wed, 06 Jun 2018 12:29:31 +0000
Message-ID: <41573.c395051126@nixpkgs.nixlore.dev>
In-Reply-To: <41573@nixpkgs.nixlore.dev>
References: <41573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41573#issuecomment-395051126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41573&attempt_id=e33d6cf0-6cec-4c05-b6b4-df026ff02587)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ich2f3n52l6jhdsfhas93zqpkyss9cca-perl-5.24.3/bin/perl"
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/xz7s9qgha359g0fihy0c2yibvn1qiink-gnumake-4.2.1/bin/make -f"
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101...
/nix/store/9r69ry789sr8m7adwcw1iyib1qfmc6lp-debootstrap-1.0.101
```
