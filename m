From: "Ben Zhang" <benzhangniu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.lerna: init at 2.0.0
Date: Wed, 09 Aug 2017 23:35:24 +0000
Message-ID: <28090.patch.3bfce2f55ff5@nixpkgs.nixlore.dev>
In-Reply-To: <28090@nixpkgs.nixlore.dev>
References: <28090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28090/commits/3bfce2f55ff530d6e78f67cedb13e12711f5baa5
X-GitHub-Login: ben-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v6.json       |     1 +
 .../node-packages/node-packages-v6.nix        | 10247 +++++++++-------
 2 files changed, 5531 insertions(+), 4717 deletions(-)

[nixlore: this patch is 463910 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3bfce2f55ff530d6e78f67cedb13e12711f5baa5.patch
