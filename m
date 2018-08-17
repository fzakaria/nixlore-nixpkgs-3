From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffstat: 1.61 -> 1.62
Date: Fri, 17 Aug 2018 11:29:58 +0000
Message-ID: <45243.c413837218@nixpkgs.nixlore.dev>
In-Reply-To: <45243@nixpkgs.nixlore.dev>
References: <45243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45243#issuecomment-413837218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45243&attempt_id=2e1b95d0-84dc-478a-85ab-955703d2c54b)

Attempted: diffstat

Partial log (click to expand)
```
/nix/store/4pzf0bqxypqiwyi0qcvbcwl1j2ck5613-coreutils-8.29/bin/install -c -m 644 ./diffstat.1 /nix/store/waaz2hnbc52pw7c51ysfqqgr0rxi1mwi-diffstat-1.62/share/man/man1/diffstat.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/waaz2hnbc52pw7c51ysfqqgr0rxi1mwi-diffstat-1.62
shrinking /nix/store/waaz2hnbc52pw7c51ysfqqgr0rxi1mwi-diffstat-1.62/bin/diffstat
gzipping man pages under /nix/store/waaz2hnbc52pw7c51ysfqqgr0rxi1mwi-diffstat-1.62/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/waaz2hnbc52pw7c51ysfqqgr0rxi1mwi-diffstat-1.62/bin
patching script interpreter paths in /nix/store/waaz2hnbc52pw7c51ysfqqgr0rxi1mwi-diffstat-1.62
checking for references to /build in /nix/store/waaz2hnbc52pw7c51ysfqqgr0rxi1mwi-diffstat-1.62...
/nix/store/waaz2hnbc52pw7c51ysfqqgr0rxi1mwi-diffstat-1.62
```
