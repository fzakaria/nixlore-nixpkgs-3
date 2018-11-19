From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Future of package updaters in Nixpkgs
Date: Mon, 19 Nov 2018 03:07:35 +0000
Message-ID: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For the last few months, we've had @ryantm's nixpkgs-update tooling. IMO it has been very successful and has lead to many more packages being up to date than in the past. Can we make it *the official* package updater of Nixpkgs? That is, will this be the one true automated updater going forward. Likewise, is it reasonable to start removing some of the older ways of doing this still in Nixpkgs, like:

- common-updater
- upstream-updater
- maintainers/scripts/update.nix

I tend to think this tooling is better kept and maintained in a separate repo, but perhaps not all do. Some of the above may still have legitimate use cases that nixpkgs-update doesn't handle. Feel free to strongly disagree with this! It might also be worth integrating these into nixpkgs-update .

Pinging current contributors to these updaters to see if they are still useful:

/cc @7c6f434c @jtojnar @garbas @dezgeg @taku0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50665
