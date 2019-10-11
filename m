From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: fix build on release-19.09
Date: Fri, 11 Oct 2019 01:49:39 +0000
Message-ID: <70936.c540865606@nixpkgs.nixlore.dev>
In-Reply-To: <70936@nixpkgs.nixlore.dev>
References: <70936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70936#issuecomment-540865606
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen Thanks for this fix.

Like you say, `hackage-packages.nix` shouldn't be edited on the `master` or `haskell-updates` branches.  But I'm not sure what the policy is for the release branches.

Maybe @peti could help us out and let us know how the `hackage-packages.nix` file is managed on the release branches?
