From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing haskellPackages.yst fails
Date: Sat, 23 Sep 2017 08:51:10 +0000
Message-ID: <29552.c331620868@nixpkgs.nixlore.dev>
In-Reply-To: <29552@nixpkgs.nixlore.dev>
References: <29552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29552#issuecomment-331620868
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version in available in the haskell-updates branch (updated everyday) but on another repo.
I thought there was an override file but didn't know it was configuration common.
Didn't know about the jailbraik thing it's awesome thanks. Yet it seems like a waste to build a jail when the required aeson is available in nixpkgs, it would be best to fix hackage2nix to check for maximum versions.
So I am not sure I should send a jail PR for that (it did work though).
