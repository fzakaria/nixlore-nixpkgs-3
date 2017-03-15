From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firbase-tools: init at 3.9.1
Date: Wed, 15 Mar 2017 20:41:46 +0000
Message-ID: <23931.patch.0dc410b096ee@nixpkgs.nixlore.dev>
In-Reply-To: <23931@nixpkgs.nixlore.dev>
References: <23931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23931/commits/0dc410b096ee81479d1c9c18c4dc71f4140b9aeb
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v4.nix        |   616 +-
 .../node-packages/node-packages-v6.json       |     1 +
 .../node-packages/node-packages-v6.nix        | 21271 +++++++++-------
 pkgs/top-level/all-packages.nix               |     2 +
 4 files changed, 12062 insertions(+), 9828 deletions(-)

[nixlore: this patch is 1017836 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0dc410b096ee81479d1c9c18c4dc71f4140b9aeb.patch
