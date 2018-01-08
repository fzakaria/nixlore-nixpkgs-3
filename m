From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Mon, 08 Jan 2018 22:55:34 +0000
Message-ID: <31982.r87366751@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#pullrequestreview-87366751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
--     0

 55 4743k   55 2611k    0     0  2611k      0  0:00:01 --:--:--  0:00:01 6765k

100 4743k  100 4743k    0     0  474
3k      0  0:00:
0
1 --:--:--  0:00:01 7
650k

cannot build derivation ‘/nix/store/iy9snl3c0f6i0gya4as8sval90bb6ywx-rustc-1.22.1.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/iy9snl3c0f6i0gya4as8sval90bb6ywx-rustc-1.22.1.drv’ failed
```
