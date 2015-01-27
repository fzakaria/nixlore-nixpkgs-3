From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Tue, 27 Jan 2015 23:46:37 +0000
Message-ID: <5025.c71753496@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-71753496
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed this, and it works well with haskellPackages. However, it seems to break xmonad on haskellngPackages, mainly due to there being no wrapper derivation in it.

Might require a bit more work to get it working over there, but as it stands, it breaks my xmonad and there's little reason for users to migrate back to haskellPackages, with GHC 7.10.1 on the horizon.

With haskell-ng support I'd like to see this fast-tracked into master, though :+1:
