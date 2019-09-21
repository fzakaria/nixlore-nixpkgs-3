From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.pinboard-notes-backup: mark not broken
Date: Sat, 21 Sep 2019 16:19:55 +0000
Message-ID: <69215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69215
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Marks the pinboard-notes-backup Hackage package as not broken.

I’m the maintainer of this package; it broke in the LTS Haskell 13 to 14 transition because its dependencies could no longer be satisfied. I updated the package and published the update to Hackage. That updated version is now in Nixpkgs master so this package can be marked as unbroken.

###### Things done

- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions

###### Notify maintainers

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69215
base-commit: b4a1ae811c604a88bf811f1750c5d7c74236a91d
