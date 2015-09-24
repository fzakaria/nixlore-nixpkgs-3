From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS installer (14.12): reconfiguration requires network due to (sic!) manual rebuild
Date: Thu, 24 Sep 2015 09:52:33 +0000
Message-ID: <10036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10036
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-package changes to the live installer's `configuration.nix` and consequent rebuild-switch cause network access to download manual-related things.

This causes problems when the network is unavailable -- and indeed, in the cases when this editing of configuration is for network's sake.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10036
