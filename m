From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python.pkgs.irc: 14.2.2 -> 16.4
Date: Mon, 03 Sep 2018 00:31:34 +0000
Message-ID: <45964.c417971486@nixpkgs.nixlore.dev>
In-Reply-To: <45964@nixpkgs.nixlore.dev>
References: <45964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45964#issuecomment-417971486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45964&attempt_id=9beccf88-408b-4aaf-999c-c8b654006e85)

Attempted: errbot, python27Packages.inflect, python27Packages.irc, python27Packages.jaraco_classes, python27Packages.jaraco_collections, python27Packages.jaraco_itertools

The following builds were skipped because they don't evaluate on x86_64-linux: python27Packages.ja

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lfwrbas9sdrnadkyrsywb0g94xp2mjpv-errbot-5.2.0/lib  /nix/store/lfwrbas9sdrnadkyrsywb0g94xp2mjpv-errbot-5.2.0/bin
patching script interpreter paths in /nix/store/lfwrbas9sdrnadkyrsywb0g94xp2mjpv-errbot-5.2.0
checking for references to /build in /nix/store/lfwrbas9sdrnadkyrsywb0g94xp2mjpv-errbot-5.2.0...
wrapping `/nix/store/lfwrbas9sdrnadkyrsywb0g94xp2mjpv-errbot-5.2.0/bin/errbot'...
/nix/store/lfwrbas9sdrnadkyrsywb0g94xp2mjpv-errbot-5.2.0
/nix/store/6anwg1j9ay3aiypszhxg468z3cmd1x85-python2.7-inflect-1.0.0
/nix/store/y4l47vbkjspkbaly56b8nvrdmns4nwxc-python2.7-irc-16.4
/nix/store/67psa9g2b9abkywnqrsigh7wr0jxm6n0-python2.7-jaraco.classes-1.5
/nix/store/g8y405kvb8p3agblpy8a19vvvx3q50k5-python2.7-jaraco.collections-1.5.3
/nix/store/d2ip3svqq9ilwk981zal55s1f18lkx9r-python2.7-jaraco.itertools-2.4
```
