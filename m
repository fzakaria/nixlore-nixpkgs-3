From: "vladki" <vlad@kirillov.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages: regenerate
Date: Wed, 10 Jul 2019 11:36:36 +0000
Message-ID: <64566.patch.7178a4b14518@nixpkgs.nixlore.dev>
In-Reply-To: <64566@nixpkgs.nixlore.dev>
References: <64566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64566/commits/7178a4b14518b0fcee47ae2562595aa26dc4b8f9
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v10.nix       | 2460 ++++++++++-------
 .../node-packages/node-packages-v12.nix       |   43 +-
 .../node-packages/node-packages-v8.nix        |  557 ++--
 3 files changed, 1766 insertions(+), 1294 deletions(-)

[nixlore: this patch is 286611 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7178a4b14518b0fcee47ae2562595aa26dc4b8f9.patch
