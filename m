From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python.pkgs.irc: 14.2.2 -> 16.4
Date: Mon, 03 Sep 2018 00:29:02 +0000
Message-ID: <45964.c417971289@nixpkgs.nixlore.dev>
In-Reply-To: <45964@nixpkgs.nixlore.dev>
References: <45964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45964#issuecomment-417971289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45964&attempt_id=8880a759-6727-4d8b-82d4-d6ddfe9f0a4b)

Attempted: python.pkgs.irc, python3.pkgs.irc

Partial log (click to expand)
```
Requirement already satisfied: inflect in /nix/store/a31wsn7slj0zb5m96ng3kx0042ghwp8v-python3.6-inflect-1.0.0/lib/python3.6/site-packages (from jaraco.itertools>=1.8->irc==16.4) (1.0.0)
Installing collected packages: irc
Successfully installed irc-16.4
/private/tmp/nix-build-python3.6-irc-16.4.drv-0/irc-16.4
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ca6gcyazil3zcxd5nbsif6rr6fmhdg8h-python3.6-irc-16.4/lib
patching script interpreter paths in /nix/store/ca6gcyazil3zcxd5nbsif6rr6fmhdg8h-python3.6-irc-16.4
/nix/store/3p3xmk2nwb9814fnzyhlanjidqcg7vyh-python2.7-irc-16.4
/nix/store/ca6gcyazil3zcxd5nbsif6rr6fmhdg8h-python3.6-irc-16.4
```
