From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Fri, 02 Jan 2015 14:10:07 +0000
Message-ID: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR brings in XAPI, or Xenserver or XCP if you want to call it like that.
XAPI is build out of a lot of individual packages and ocaml dependencies, and the PR contains all of them.

The PR should be safe to merge as it only upgrades three ocaml packages and adds a ton of new packages.
Every package built at least once on my local machine.

XAPI is not expected to be usable yet. The packages might have to be adapted or fixed when the nixos modules are written.

I would appreciate an early merge to allow more people to start playing with the XAPI tools. I also intend to invite the people behind XAPI/Xenserver to have a look at the NixOS integration once the raw packages have been merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5529
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
