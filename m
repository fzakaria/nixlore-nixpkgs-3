From: "Nicolas Petton" <nicolas@petton.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove broken node packages
Date: Tue, 05 Apr 2016 15:54:29 +0000
Message-ID: <14475.patch.2a36723f0990@nixpkgs.nixlore.dev>
In-Reply-To: <14475@nixpkgs.nixlore.dev>
References: <14475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14475/commits/2a36723f0990504df66335f5676c396b8debbcc9
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Remove broken upstream packages and packages that do not exist
  anymore.
* Add eslint.

Building node-packages-generated.nix with the latest npm2nix did not
work, I had to update a dependency in npm2nix to resolve the issue, see
https://github.com/NixOS/npm2nix/pull/37
---
 pkgs/top-level/node-packages-generated.nix | 40205 ++++++++++---------
 pkgs/top-level/node-packages.json          |    10 +-
 2 files changed, 21097 insertions(+), 19118 deletions(-)

[nixlore: this patch is 2274010 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/2a36723f0990504df66335f5676c396b8debbcc9.patch
