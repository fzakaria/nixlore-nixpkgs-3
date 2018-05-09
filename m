From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Wed, 09 May 2018 15:10:00 +0000
Message-ID: <34231.c387772346@nixpkgs.nixlore.dev>
In-Reply-To: <34231@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#issuecomment-387772346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34231&attempt_id=9f13509b-0c75-4c3a-b8e3-21fe979b3f64)

Attempted: python37

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4/lib  /nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4/bin
patching script interpreter paths in /nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4
/nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4/lib/python3.7/config-3.7m-aarch64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4/lib/python3.7/config-3.7m-aarch64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4/lib/python3.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4/bin/python3.7m-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4...
wrong ELF type
/nix/store/zj5zn76a37p2mihs2r4yy7zccfrvvcml-python3-3.7.0b4
```
