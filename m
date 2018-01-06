From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotty: wrap to prevent installing all the files in profile
Date: Sat, 06 Jan 2018 23:54:03 +0000
Message-ID: <33330.r87087234@nixpkgs.nixlore.dev>
In-Reply-To: <33330@nixpkgs.nixlore.dev>
References: <33330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33330#pullrequestreview-87087234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
0:00
:01 --:--:-- 9827
k

building path(s) ‘/nix/store/sfxlq7ncb8ffw6crs36a2559mrdwf84x-dotty-bare-0.4.0-RC1’
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
builder for ‘/nix/store/cr88l5w48z0fwgnx2h1izzk9xdp9a5yp-dotty-bare-0.4.0-RC1.drv’ failed with exit code 254
cannot build derivation ‘/nix/store/mzkz2p68i1vfvl3xy9szid46164bifqf-dotty-0.4.0-RC1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mzkz2p68i1vfvl3xy9szid46164bifqf-dotty-0.4.0-RC1.drv’ failed
```
