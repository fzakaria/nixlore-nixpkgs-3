From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Haskell package set to LTS 15.5 (plus other fixes)
Date: Wed, 01 Apr 2020 00:31:50 +0000
Message-ID: <83164.c606958744@nixpkgs.nixlore.dev>
In-Reply-To: <83164@nixpkgs.nixlore.dev>
References: <83164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83164#issuecomment-606958744
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that the switch to `bootPkgs = packages.ghc865Binary;` broke musl support?

https://github.com/nh2/static-haskell-nix/issues/73#issuecomment-606958059

(I haven't fully determined whether it's this PR that introduced it, just asking here because it's the latest `haskell-updates` PR so you might know.)
