From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 17:49:41 +0000
Message-ID: <47023.c423274160@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423274160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=80c37133-1d00-413f-b2c4-4be87742f74d)

Attempted: nethack-qt

Partial log (click to expand)
```
touch /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/perm /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/record /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/logfile /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/xlogfile
( cd /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir ; true  perm record logfile xlogfile ; \
                true  perm record logfile xlogfile ; \
                chmod 0600 perm record logfile xlogfile )
true; cp -n sys/unix/sysconf /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/sysconf; true  /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/sysconf; true  /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/sysconf; chmod 0600 /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/sysconf; bdftopcf win/X11/nh10.bdf > /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir/nh10.pcf; (cd /nix/store/96mwk8n5azrcwrlzwqlrnxdq4jrl6s07-nethack-qt-3.6.1/games/lib/nethackdir; mkfontdir);
/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash: bdftopcf: command not found
You may also want to reinstall the man pages via the doc Makefile.
install: cannot stat 'util/dlb': No such file or directory
builder for '/nix/store/j3q7912ysgmgi4f0grk6zlihwpn1gd06-nethack-qt-3.6.1.drv' failed with exit code 1
error: build of '/nix/store/j3q7912ysgmgi4f0grk6zlihwpn1gd06-nethack-qt-3.6.1.drv' failed
```
