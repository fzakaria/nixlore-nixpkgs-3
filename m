From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.pandoc-crossref: downgrade to latest working
Date: Thu, 20 Feb 2020 12:03:27 +0000
Message-ID: <80556.c588986979@nixpkgs.nixlore.dev>
In-Reply-To: <80556@nixpkgs.nixlore.dev>
References: <80556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80556#issuecomment-588986979
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently it will be 2.9. Will this update backported to 20.03?

I don't believe it will, although maybe @peti could clarify this?

If it is not backported, then on the release-20.03 branch, you can directly edit the `hackage-packages.nix` file, since it is no longer automatically updated.

However, we tend not to get many fixes for Haskell stuff to release branches, so I'm not sure exactly how this stuff should be handled.
