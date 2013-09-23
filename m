From: "DriesVanDaele" <DriesVanDaele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] add the mpc (mpd cli client) package
Date: Mon, 23 Sep 2013 13:50:49 +0000
Message-ID: <1002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1002
X-GitHub-Login: DriesVanDaele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- the package name 'mpc' was already spoken for in all-packages.nix, so I settled on 'mpc_cli'.
- I suspect the preConfigure expression can be written in a better manner, but it's currently beyond my capabilities to do so myself. That expression is necessary in order to successfully compile the package, so it can't simply be omitted.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1002
base-commit: 6fc9f0ee91f13e0614b99d7ef2e2aaaa5a864510
