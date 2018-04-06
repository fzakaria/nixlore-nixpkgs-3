From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 13:12:45 +0000
Message-ID: <38483.c379248984@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379248984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=90c667a1-bebd-4fc5-b1ba-30f2d265fe11)

Attempted: beancount, bonfire, buku, home-assistant, mitmproxy, python

Partial log (click to expand)
```
    0 --:--:-- --:--:--
 --:--:-
-
0

 51 16668   51  8630    0     0   8630      0  0:00:01 --:--:--  0:00:01 13742

100 16668  100 16668    0     0  16668      0  0:00:01 --:--:--  0:00:01 26457

cannot build derivation ‘/nix/store/yqxk9dgzjw2377fq0cq6v8zahy4120mv-python3.6-keyring-12.0.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1cz1casdbbfddyndg8qa4z419rdc15a5-bonfire-unstable-2017-01-19.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1cz1casdbbfddyndg8qa4z419rdc15a5-bonfire-unstable-2017-01-19.drv’ failed
```
