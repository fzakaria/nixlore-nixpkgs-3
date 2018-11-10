From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.42 -> 2.43
Date: Sat, 10 Nov 2018 10:41:42 +0000
Message-ID: <50157.c437574741@nixpkgs.nixlore.dev>
In-Reply-To: <50157@nixpkgs.nixlore.dev>
References: <50157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50157#issuecomment-437574741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50157&attempt_id=5daa3722-f9d4-4343-abad-b749a06f0438)

Attempted: chromedriver

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gwibp37kl5wp53mzjpzjb8c3w90xhalg-chromedriver-2.43
shrinking /nix/store/gwibp37kl5wp53mzjpzjb8c3w90xhalg-chromedriver-2.43/bin/.chromedriver-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwibp37kl5wp53mzjpzjb8c3w90xhalg-chromedriver-2.43/bin
patching script interpreter paths in /nix/store/gwibp37kl5wp53mzjpzjb8c3w90xhalg-chromedriver-2.43
checking for references to /build in /nix/store/gwibp37kl5wp53mzjpzjb8c3w90xhalg-chromedriver-2.43...
/nix/store/gwibp37kl5wp53mzjpzjb8c3w90xhalg-chromedriver-2.43
```
