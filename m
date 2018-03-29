From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxhkd: 0.5.8 -> 0.5.9
Date: Thu, 29 Mar 2018 16:52:46 +0000
Message-ID: <38052.c377300142@nixpkgs.nixlore.dev>
In-Reply-To: <38052@nixpkgs.nixlore.dev>
References: <38052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38052#issuecomment-377300142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38052&attempt_id=599eacff-39c1-4f78-8ff9-465ec65ebbd1)

Attempted: sxhkd

Partial log (click to expand)
```
shrinking /nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9/bin/sxhkd
gzipping man pages under /nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9/bin
patching script interpreter paths in /nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9
/nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9/share/doc/sxhkd/examples/notification/sxhkd_notify: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9/share/doc/sxhkd/examples/notification/autostart: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9/share/doc/sxhkd/examples/background_shell/shell: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9...
/nix/store/37xkwjyvbsdrkdgfpdj3flbb9x1lvdfm-sxhkd-0.5.9
```
