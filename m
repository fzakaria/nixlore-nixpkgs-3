From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix in nixpkgs 18.03 is broken for packages with Unicode in .cabal file
Date: Thu, 03 May 2018 12:40:13 +0000
Message-ID: <39806.c386281748@nixpkgs.nixlore.dev>
In-Reply-To: <39806@nixpkgs.nixlore.dev>
References: <39806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39806#issuecomment-386281748
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in aa0c2d59fc811850355d898fda8eb27fd3031689. I updated only cabal2nix, not all of Hackage, which would feel a bit too risky for a stable branch.
