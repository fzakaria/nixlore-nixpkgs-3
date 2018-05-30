From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.3.0 -> 1.3.1
Date: Wed, 30 May 2018 17:49:55 +0000
Message-ID: <41263.c393256116@nixpkgs.nixlore.dev>
In-Reply-To: <41263@nixpkgs.nixlore.dev>
References: <41263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41263#issuecomment-393256116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41263&attempt_id=5b23c268-93e7-48b2-aaaa-30cde084966a)

Attempted: qutebrowser

Partial log (click to expand)
```
compiling generated/JSIDBOpenDBRequest.cpp
[14659/17795] CXX obj/content/common/common/throttling_url_loader.o
[14660/17795] CXX obj/content/common/common/swapped_out_messages.o
building of '/nix/store/5ldlljz00mkkbgz0m42wb7cz4937l5pc-qtwebengine-5.10.1.drv' timed out after 4000 seconds
compiling generated/JSIDBRequest.cpp
compiling generated/JSIDBTransaction.cpp
building of '/nix/store/m6a5m8f7j5gyky76af602x7fzb58bhnl-qtwebkit-5.9.1.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/2y82mc1zv8pf8dlv54a2rk6i349z8fwq-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vxab72i0f4llpw5klmwjrlr9xkjdlyic-qutebrowser-1.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vxab72i0f4llpw5klmwjrlr9xkjdlyic-qutebrowser-1.3.1.drv' failed
```
