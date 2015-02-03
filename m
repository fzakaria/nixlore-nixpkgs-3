From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Tue, 03 Feb 2015 13:59:43 +0000
Message-ID: <5025.c72654324@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-72654324
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, do we want to save compatibility there? Users would just need to rename packages in their configurations. I'm asking because renaming to the old scheme would break `haskellngPackages` by default and also IIRC things like `haskell-ng.packages.ghc784` wouldn't work (they don't have old attribute names at all).
