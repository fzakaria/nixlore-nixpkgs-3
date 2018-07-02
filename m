From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports_shutil_get_terminal_size: 1.0 -> 2018-06-30
Date: Mon, 02 Jul 2018 15:55:24 +0000
Message-ID: <42840.c401851191@nixpkgs.nixlore.dev>
In-Reply-To: <42840@nixpkgs.nixlore.dev>
References: <42840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42840#issuecomment-401851191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42840&attempt_id=2f35a3ce-e8f2-41b2-85ed-814e1ca16729)

Attempted: python2.pkgs.backports_shutil_get_terminal_size

The following builds were skipped because they don't evaluate on aarch64-linux: python3.pkgs.backports_shutil_get_terminal_size

Partial log (click to expand)
```
reading manifest file 'backports.shutil_get_terminal_size.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'backports.shutil_get_terminal_size.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/ac8wm859rz605vman44rhyv6kazpci7z-python2.7-backports.shutil_get_terminal_size-unstable-2016-02-21
```
