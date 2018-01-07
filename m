From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miller: 5.2.2 -> 5.3.0
Date: Sun, 07 Jan 2018 15:11:21 +0000
Message-ID: <33569.r87101770@nixpkgs.nixlore.dev>
In-Reply-To: <33569@nixpkgs.nixlore.dev>
References: <33569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33569#pullrequestreview-87101770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/2bxj602434zivdppy1kkj53yp5196whd-source.drv
  /nix/store/q9fb2hpycrybslhnnwbl5gn5hjkghjxs-miller-5.3.0.drv
building path(s) ‘/nix/store/1d6lhg3gmws7r2lg5nfcmj2dkpvjy68q-source’
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
builder for ‘/nix/store/2bxj602434zivdppy1kkj53yp5196whd-source.drv’ failed with exit code 254
cannot build derivation ‘/nix/store/q9fb2hpycrybslhnnwbl5gn5hjkghjxs-miller-5.3.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/q9fb2hpycrybslhnnwbl5gn5hjkghjxs-miller-5.3.0.drv’ failed
```
