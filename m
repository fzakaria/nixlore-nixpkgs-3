From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Merge nixpkgs.config.perlPackageOverrides
Date: Thu, 21 Jul 2016 13:23:13 +0000
Message-ID: <17148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17148
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can define `nixpkgs.config.packageOverrides` in multiple modules, and those overrides will be merged. While this does not work for `perlPackageOverrides` - it gets replaced by the latest module imported.

If this is the right thing, we might want to do similar things for other package sets. I'm not sure about haskell, because it's override function gets two arguments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17148
base-commit: 77a9ab33a66bf2c3430b638f0aa9757f8842115e
