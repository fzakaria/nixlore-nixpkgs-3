From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kconfig-frontends: update and fixups
Date: Sat, 08 Sep 2018 00:52:37 +0000
Message-ID: <46351.c419600285@nixpkgs.nixlore.dev>
In-Reply-To: <46351@nixpkgs.nixlore.dev>
References: <46351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46351#issuecomment-419600285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46351&attempt_id=5b25a815-f9af-46b3-85b3-7606d1ee69f7)

Attempted: kconfig-frontends

Partial log (click to expand)
```
shrinking /nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1/bin/kconfig-nconf
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1/lib  /nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1/bin
patching script interpreter paths in /nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1
/nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1/bin/.kconfig-diff-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1/bin/kconfig: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1/bin/kconfig-merge: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1/bin/kconfig-tweak: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1...
/nix/store/13lbrl527x2qw0a9l7yl9nbj1yj4rivy-kconfig-frontends-4.11.0.1
```
