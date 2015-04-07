From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wl-pprint-text build failure on GHC-7.10.1
Date: Tue, 07 Apr 2015 22:00:20 +0000
Message-ID: <7247.c90745106@nixpkgs.nixlore.dev>
In-Reply-To: <7247@nixpkgs.nixlore.dev>
References: <7247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7247#issuecomment-90745106
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see there's an [old patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix#L232) of wl-pprint-text getting in the way. If I remove that it builds fine.

TIL to always first look in `pkgs/development/haskell-modules/configuration-*.nix` in case of Haskell package problems.
