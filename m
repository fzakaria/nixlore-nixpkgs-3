From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs-ng: unbreak - Backport from master
Date: Mon, 22 Apr 2019 08:09:28 +0000
Message-ID: <59567.c485358674@nixpkgs.nixlore.dev>
In-Reply-To: <59567@nixpkgs.nixlore.dev>
References: <59567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59567#issuecomment-485358674
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building of '/nix/store/q73fa6zmsz1g4a91b2y3x530pikfqnvc-ghc-api-ghcjs-8.6.2.drv' timed out after 3600 seconds
```
Yeah, ghcjs needs more than an hour to compile.
If it's any help, it #WorksForMe:
![2019-04-22-100824_1529x290_scrot](https://user-images.githubusercontent.com/1202014/56490775-9f564e80-64e6-11e9-9a9d-72dbb3803687.png)

Though I cannot test darwin. With aarch64-linux I'm not sure whether that's supposed to work yet.
