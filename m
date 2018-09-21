From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on macOS fails with undefined symbols related to iconv.
Date: Fri, 21 Sep 2018 01:19:14 +0000
Message-ID: <46814.c423383352@nixpkgs.nixlore.dev>
In-Reply-To: <46814@nixpkgs.nixlore.dev>
References: <46814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46814#issuecomment-423383352
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

18.03 does not have this issue. You can install from it with:

```
nix-env -f channel:nixos-18.03 -iA ghc
```
