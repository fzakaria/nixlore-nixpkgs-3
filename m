From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guake: 3.2.0 -> 3.2.1
Date: Mon, 30 Apr 2018 23:49:18 +0000
Message-ID: <39774.c385561739@nixpkgs.nixlore.dev>
In-Reply-To: <39774@nixpkgs.nixlore.dev>
References: <39774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39774#issuecomment-385561739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39774&attempt_id=753f1f3b-3265-4f75-b3ee-9885f4a5c9c5)

Attempted: guake

Partial log (click to expand)
```
        install -Dm644 "$f" "//nix/store/2gsnv6pm2b5n3j4hjvl1jalxpn3ahxdf-guake-3.2.1/share/locale/$lb/LC_MESSAGES/guake.mo"; \
done;
# you probably want to execute this target with sudo:
# sudo make install
Installing from on your system is not recommended.
Please prefer you application package manager (apt, yum, ...)
/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash: /usr/bin/env: No such file or directory
make: *** [Makefile:77: install-guake] Error 127
builder for '/nix/store/5lsbisa7mj86qm60pscmpi1zjwa2gcay-guake-3.2.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/5lsbisa7mj86qm60pscmpi1zjwa2gcay-guake-3.2.1.drv' failed
```
