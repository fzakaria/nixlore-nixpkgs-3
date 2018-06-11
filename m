From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: 52.8.0esr-7.5-1 -> 52.8.1esr-7.5-1
Date: Mon, 11 Jun 2018 21:44:12 +0000
Message-ID: <41851.c396397129@nixpkgs.nixlore.dev>
In-Reply-To: <41851@nixpkgs.nixlore.dev>
References: <41851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41851#issuecomment-396397129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41851&attempt_id=1bc5fa7f-b299-43a5-9873-c5467ea9ecfd)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
shrinking /nix/store/kn0p0b1bmvdvjzp3z7ph6k03gf4x3q8m-tor-browser-unwrapped-7.5.5/lib/firefox-52.8.1/libssl3.so
shrinking /nix/store/kn0p0b1bmvdvjzp3z7ph6k03gf4x3q8m-tor-browser-unwrapped-7.5.5/lib/firefox-52.8.1/libfreeblpriv3.so
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kn0p0b1bmvdvjzp3z7ph6k03gf4x3q8m-tor-browser-unwrapped-7.5.5/lib  /nix/store/kn0p0b1bmvdvjzp3z7ph6k03gf4x3q8m-tor-browser-unwrapped-7.5.5/bin
patching script interpreter paths in /nix/store/kn0p0b1bmvdvjzp3z7ph6k03gf4x3q8m-tor-browser-unwrapped-7.5.5
/nix/store/kn0p0b1bmvdvjzp3z7ph6k03gf4x3q8m-tor-browser-unwrapped-7.5.5/lib/firefox-52.8.1/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kn0p0b1bmvdvjzp3z7ph6k03gf4x3q8m-tor-browser-unwrapped-7.5.5...
running install tests
Mozilla Firefox 52.8.1
/nix/store/kn0p0b1bmvdvjzp3z7ph6k03gf4x3q8m-tor-browser-unwrapped-7.5.5
```
