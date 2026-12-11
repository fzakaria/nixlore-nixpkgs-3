From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{changelog-d,dconf2nix}: Propagate maintainers
Date: Fri, 11 Dec 2026 13:31:31 +0000
Message-ID: <594070.r6299495886@nixpkgs.nixlore.dev>
In-Reply-To: <594070@nixpkgs.nixlore.dev>
References: <594070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594070#pullrequestreview-6299495886
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211133131.SZDKabqRezxMMg1Mg5irXRSXmqyMU_WEdYIupEVLwz0@z>

The maintainer attribute could also be inserted into the expressions directly using `cabal2nix`'s `--maintainer` flag. Maybe that's feasible, especially if an update script exists.
