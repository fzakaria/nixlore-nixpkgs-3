From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-scripts: new expression
Date: Tue, 10 Jun 2014 15:39:10 +0000
Message-ID: <2887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2887
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The various nix-prefetch-\* scripts are quite useful to obtain hashes for the sources of 
packages, and I don't want to search them inside nixpkgs each time I need them, so I 
packaged them. `nix-prefetch-url` is already installed with `nix` itself, so that's not 
included here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2887
base-commit: bd7f3fbf0f1294e5b32caacbfa66b984aec85c5f
