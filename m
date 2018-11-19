From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [wip] Remove lib functions from all-packages.nix attrs
Date: Mon, 19 Nov 2018 20:08:04 +0000
Message-ID: <50776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50776
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are a bunch of these lib functions exposed in all-packages.nix. We should be able to hide them behind a let binding.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50776
base-commit: 67f829c284df84c7a2a5ed16f86a4c361ee74e9a
