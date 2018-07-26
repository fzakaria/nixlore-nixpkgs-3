From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release/metrics: drop requiredSystemFeatures
Date: Thu, 26 Jul 2018 16:36:59 +0000
Message-ID: <44131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44131
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lack of a "benchmark" machine on Hydra prevents it from building, and that blocks channels.

/cc @grahamc, @domenkozar.  This is just a quick fix.  I could set up a spare [core2duo machine](https://github.com/orgs/NixOS/teams/nix-core/discussions/4) for this later, for example.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44131
base-commit: 886871538c15681575925a990a3f1b68ed9d5477
