From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos: configurable system-wide malloc
Date: Wed, 24 Apr 2019 21:13:21 +0000
Message-ID: <60187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60187
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more general alternative to https://github.com/NixOS/nixpkgs/pull/59955 that allows choosing among a predefined set of providers.  The implementation is pretty bad but does "work".  Ideally this would be improved upon later.

If this variant is deemed too much for the niche functionality it provides, I'm happy to go back to a more limited version under hardened. (From my pov, only the hardened allocator is really of interest).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60187
base-commit: 87bc514620998a3e64278a3eadbe660c51bafabe
