From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-helper 0.8.0.2 miss dependencies in nixos
Date: Fri, 07 Sep 2018 08:52:30 +0000
Message-ID: <45515.c419370719@nixpkgs.nixlore.dev>
In-Reply-To: <45515@nixpkgs.nixlore.dev>
References: <45515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45515#issuecomment-419370719
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've git clone the latest cabal-helper-0.8.1.2 and loose the upper bound of temporary. (In nixos-unstable, temporary is 1.3.0.0. And it compiles successfully.

Nowever, in nixos-unstable, the cabal-helper is 0.8.1.0.


I don't know why nixos-unstable doesn't have the lastest cabal-helper even I did `nix-channel --update
`. Is there anyway to update cabal-helper to nixos-unstable?
