From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findutils: disable a bogus test
Date: Sat, 15 Sep 2018 19:05:59 +0000
Message-ID: <46669.c421618207@nixpkgs.nixlore.dev>
In-Reply-To: <46669@nixpkgs.nixlore.dev>
References: <46669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46669#issuecomment-421618207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46669&attempt_id=2eb3a7ed-8a5b-4d40-84ec-01cc1a7e8c04)

Attempted: findutils

Partial log (click to expand)
```
shrinking /nix/store/lkknkfq4nc6xgkqkmlfvsclcv9fmw7sm-findutils-4.6.0/bin/xargs
shrinking /nix/store/lkknkfq4nc6xgkqkmlfvsclcv9fmw7sm-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/lkknkfq4nc6xgkqkmlfvsclcv9fmw7sm-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/lkknkfq4nc6xgkqkmlfvsclcv9fmw7sm-findutils-4.6.0/libexec  /nix/store/lkknkfq4nc6xgkqkmlfvsclcv9fmw7sm-findutils-4.6.0/bin
checking for references to /build in /nix/store/lkknkfq4nc6xgkqkmlfvsclcv9fmw7sm-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/qwzn8gyzscp9cjffrk5zlnhal50ygx2z-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/qwzn8gyzscp9cjffrk5zlnhal50ygx2z-findutils-4.6.0-info...
/nix/store/lkknkfq4nc6xgkqkmlfvsclcv9fmw7sm-findutils-4.6.0
```
