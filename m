From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prefix haskell package name with "haskell-"
Date: Thu, 24 May 2018 15:36:08 +0000
Message-ID: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is related to Repology. Basically all of the haskell packages use the name attribute for just their name. It would be nice to prefix it with something like "haskell-" to make it obvious that this is the "haskell" version of the package and not something else with the same name.

See: https://repology.org/metapackage/a50/related

/cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41029
