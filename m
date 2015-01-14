From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages can't be built with GHC > 7.8
Date: Wed, 14 Jan 2015 10:31:39 +0000
Message-ID: <5568.c69897147@nixpkgs.nixlore.dev>
In-Reply-To: <5568@nixpkgs.nixlore.dev>
References: <5568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5568#issuecomment-69897147
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell NG can compile with GHC 7.10.1-rc1 fine. The name of the package set is `haskell-ng.packages.ghcHEAD.<hackage-package-name>`. This is all available in the current `master` branch.
