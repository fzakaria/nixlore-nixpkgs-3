From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regenerate CRAN packages
Date: Wed, 09 Sep 2015 12:39:14 +0000
Message-ID: <9748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9748
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @peti This needs a Hydra run, I suppose.

One way to stop fast rot of packages (after which we have to wait forever) would be to interleave "latest" and "archive" URLs, but I don't know easy way to do this. Other way would be to use https://mran.revolutionanalytics.com/snapshot/ as a mirror, which contains daily snapshots of CRAN (this may however require permission).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9748
