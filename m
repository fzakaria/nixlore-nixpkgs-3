From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python.pkgs.irc: 14.2.2 -> 16.4
Date: Mon, 03 Sep 2018 00:30:42 +0000
Message-ID: <45964.c417971419@nixpkgs.nixlore.dev>
In-Reply-To: <45964@nixpkgs.nixlore.dev>
References: <45964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45964#issuecomment-417971419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45964&attempt_id=92f8e9d8-559a-44b5-a4da-44f4e50ca7a6)

Attempted: errbot, python27Packages.inflect, python27Packages.irc, python27Packages.jaraco_classes, python27Packages.jaraco_collections, python27Packages.jaraco_itertools

The following builds were skipped because they don't evaluate on aarch64-linux: python27Packages.ja

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/x6axjgqrb7vqr9gkz5sn47h6chq7bcaz-errbot-5.2.0/lib  /nix/store/x6axjgqrb7vqr9gkz5sn47h6chq7bcaz-errbot-5.2.0/bin
patching script interpreter paths in /nix/store/x6axjgqrb7vqr9gkz5sn47h6chq7bcaz-errbot-5.2.0
checking for references to /build in /nix/store/x6axjgqrb7vqr9gkz5sn47h6chq7bcaz-errbot-5.2.0...
wrapping `/nix/store/x6axjgqrb7vqr9gkz5sn47h6chq7bcaz-errbot-5.2.0/bin/errbot'...
/nix/store/x6axjgqrb7vqr9gkz5sn47h6chq7bcaz-errbot-5.2.0
/nix/store/76r635a8njwrz1i3ba493vhyja9nvwlr-python2.7-inflect-1.0.0
/nix/store/4svqmqcf9fy6grgmm1qyg2inbg9g17f0-python2.7-irc-16.4
/nix/store/5xs61b2pdn6nn4j3jwmp9j0c8sfbz8bk-python2.7-jaraco.classes-1.5
/nix/store/ssc9b4k97cli0rqadfvbw8rwaqc29d04-python2.7-jaraco.collections-1.5.3
/nix/store/iqfg9s9px2d2bdjay6k460rd96dxdgw8-python2.7-jaraco.itertools-2.4
```
