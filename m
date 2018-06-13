From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Wed, 13 Jun 2018 16:38:47 +0000
Message-ID: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using multiple outputs we can easily build static libraries. This is a proposal to always statically link things. Needs testing & discussion before merging.

/cc @orivej @nlewo @xeji

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41935
base-commit: 819f47bb36a9fbfa833abf323b1021d36cc60030
