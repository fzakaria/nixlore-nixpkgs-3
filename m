From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elasticsearch module: add package option
Date: Tue, 15 Sep 2015 20:52:38 +0000
Message-ID: <9880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9880
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow different versions of elasticsearch to be run as a service via the NixOS `elasticsearch` module.

Usage:

``` nix
   services.elasticsearch.enable = true;
   services.elasticsearch.package = myespkg;
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9880
base-commit: d243a5d0c9380c4be4a4a0b66b9ee9a99cd4e284
