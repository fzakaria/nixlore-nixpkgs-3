From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum-ltc: 2.9.3.1 -> 3.0.5.1
Date: Tue, 09 Jan 2018 16:56:53 +0000
Message-ID: <33653.r87586283@nixpkgs.nixlore.dev>
In-Reply-To: <33653@nixpkgs.nixlore.dev>
References: <33653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33653#pullrequestreview-87586283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```

100  207M  100  207M    0     0
18.8M      0  0:00:11  0:00:11 --:--:-- 22.0M

building path(s) ‘/nix/store/iaq9d5v3mwm8k9qika5c32kjl48bazsy-qtwebengine-5.9.3’, ‘/nix/store/riy1lmjx5v38ks6j18h94w9fj6qr2hjn-qtwebengine-5.9.3-dev’, ‘/nix/store/s6n4ypwy87pjf51v0pq1g8b9r57ayr8c-qtwebengine-5.9.3-bin’
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
builder for ‘/nix/store/kw509b96pqp1a32dh5d4zg4r6an4f4vv-qtwebengine-5.9.3.drv’ failed with exit code 254
cannot build derivation ‘/nix/store/vzfas494j3g5055n76vzvhp6r3apfqj9-python3.6-PyQt-5.9.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/dd1din5fssa7xq6yqw6346a53zncmj4k-electrum-ltc-3.0.5.1.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/dd1din5fssa7xq6yqw6346a53zncmj4k-electrum-ltc-3.0.5.1.drv’ failed
```
