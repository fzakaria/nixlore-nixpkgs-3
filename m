From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Sat, 21 Apr 2018 21:57:58 +0000
Message-ID: <26508.c383335013@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-383335013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26508&attempt_id=cd3dd3ad-a9d5-4ed2-b80e-d8f9986b322c)

Attempted: altcoins.peercoin, altcoins.peercoind

Partial log (click to expand)
```
helpviewer_qwv.cpp:206:9: note: here
         default:        // fall through
         ^~~~~~~
remotecontrol.cpp: In member function 'void RemoteControl::receivedData()':
remotecontrol.cpp:147:15: warning: comparison is always false due to limited range of data type [-Wtype-limits]
         if (c == EOF || c == '\0')
               ^
building of '/nix/store/7zva36frfdcfa9fpydzw2wkbx26yb163-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dycd4mpqivqc2nwwy96d2263p5n1cphy-peercoin-0.5.4ppc.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6x2ifcfd4mh4fyj0yaqpddmiq17fhy8r-peercoind-0.5.4ppc.drv', '/nix/store/dycd4mpqivqc2nwwy96d2263p5n1cphy-peercoin-0.5.4ppc.drv' failed
```
