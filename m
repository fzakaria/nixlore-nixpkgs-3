From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-helper 0.8.0.2 miss dependencies in nixos
Date: Sat, 25 Aug 2018 11:48:36 +0000
Message-ID: <45515.c415963804@nixpkgs.nixlore.dev>
In-Reply-To: <45515@nixpkgs.nixlore.dev>
References: <45515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45515#issuecomment-415963804
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mpickering Thx for suggestion.

Right now, Cabal-helper in nixos-unstable is 0.8.0.2.
[Hackage](http://hackage.haskell.org/package/cabal-helper) says it's 0.8.1.0, but
[Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.cabal-helper.x86_64-linux/all?page=1) says the failure starts from 2018-05-23 cabal-helper-0.8.0.2.

That's what I know now.
 
Or is there any way to update the latest cabal-helper to nixos-channel?
