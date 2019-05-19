From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs tests not running because the compiler version check is nonsensical
Date: Sun, 19 May 2019 14:16:16 +0000
Message-ID: <61710.c493761058@nixpkgs.nixlore.dev>
In-Reply-To: <61710@nixpkgs.nixlore.dev>
References: <61710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61710#issuecomment-493761058
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Do you know why ghcjs has this `0.2.020170323` versioning scheme in nixpkgs?

At least the upstream Cabal package seems to follow the normal ghc versioning scheme:

https://github.com/ghcjs/ghcjs/blob/f4d35c734244b2a6f9048bbc8115f3008ec339e3/ghcjs.cabal#L2

```
Name:           ghcjs
Version:        8.6.0.1
```
