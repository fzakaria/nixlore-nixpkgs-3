From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod not currently compatible with Cabal 1.22
Date: Sun, 19 Apr 2015 17:26:47 +0000
Message-ID: <6496.c94298908@nixpkgs.nixlore.dev>
In-Reply-To: <6496@nixpkgs.nixlore.dev>
References: <6496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6496#issuecomment-94298908
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellngPackages` is now set at GHC 7.10.x, so this particular issue should be fixed. If in doubt, it's also possible to downgrade to `cabal-install_1_18_0_8` for GHC 7.8.x support.
