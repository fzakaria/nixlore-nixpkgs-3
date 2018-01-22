From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: clean up and fix on Darwin
Date: Mon, 22 Jan 2018 10:56:03 +0000
Message-ID: <34120.r90432350@nixpkgs.nixlore.dev>
In-Reply-To: <34120@nixpkgs.nixlore.dev>
References: <34120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34120#pullrequestreview-90432350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
gzipping man pages under /nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2/share/man/
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2/bin
patching script interpreter paths in /nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2
/nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/w4xqfxn5cn6xbg79wrp6kn69i73c1yf0-newsboat-2.10.2
```
