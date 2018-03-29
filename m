From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxhkd: 0.5.8 -> 0.5.9
Date: Thu, 29 Mar 2018 16:50:53 +0000
Message-ID: <38052.c377299543@nixpkgs.nixlore.dev>
In-Reply-To: <38052@nixpkgs.nixlore.dev>
References: <38052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38052#issuecomment-377299543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38052&attempt_id=37f739eb-1574-4716-96f7-6587b449cf28)

Attempted: sxhkd

Partial log (click to expand)
```
shrinking /nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9/bin/sxhkd
gzipping man pages under /nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9/bin
patching script interpreter paths in /nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9
/nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9/share/doc/sxhkd/examples/notification/autostart: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9/share/doc/sxhkd/examples/notification/sxhkd_notify: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9/share/doc/sxhkd/examples/background_shell/shell: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-sxhkd-0.5.9.drv-0 in /nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9...
/nix/store/psgpqlc79whix5834kvvs9klgiyinl72-sxhkd-0.5.9
```
