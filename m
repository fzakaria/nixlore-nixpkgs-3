From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages: npm2nix: add --merge key
Date: Tue, 18 Aug 2015 23:18:29 +0000
Message-ID: <9332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9332
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feature request (which I'll most certainly implement once I have enough time, but feel free to take over).

We need `--merge` key for npm2nix.

Rationale — sadly, sometimes an outage hits hosts of otherwise healthy packages, as we have a lot of packages in nodePackages, probability of that happening is pretty large.

While adding a new package (I'm adding pulp now), we want to only re-scan the relevant part of npmjs repositories and then merge the output of npm2nix into `node-packages-generated.nix`.

/cc @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9332
