From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: init at 2.3.1 (driver, daemon, lib and NixOS module)
Date: Fri, 21 Sep 2018 08:30:42 +0000
Message-ID: <47009.c423456814@nixpkgs.nixlore.dev>
In-Reply-To: <47009@nixpkgs.nixlore.dev>
References: <47009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47009#issuecomment-423456814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47009&attempt_id=3991c2f3-d511-4fb9-b7e7-4f2ffddf1457)

Attempted: linuxPackages.openrazer, python3Packages.openrazer, python3Packages.openrazer-daemon

Partial log (click to expand)
```
writing manifest file 'openrazer.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/0574z2wb4rm17xmz0mhjg8zwx31zjsp7-openrazer-2.3.1-4.14.71
/nix/store/8vg5l6r9flb1j0dykaglx8qzv651jidi-python3.6-openrazer-2.3.1
/nix/store/60qb6k9wjav06zzsc3lj487smr1bb467-openrazer_daemon-2.3.1
```
