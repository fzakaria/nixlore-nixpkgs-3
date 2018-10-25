From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vault: Enable vault UI
Date: Thu, 25 Oct 2018 00:38:21 +0000
Message-ID: <49082.patch.1b9f03accb49@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082/commits/1b9f03accb49c6eec336b06804a2779e5bee4649
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables the vault UI, which ships with vault since version 0.10
---
 pkgs/tools/security/vault/default.nix        |    42 +-
 pkgs/tools/security/vault/update-yarn-nix.sh |    12 +
 pkgs/tools/security/vault/yarn.nix           | 15737 +++++++++++++++++
 3 files changed, 15787 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/tools/security/vault/update-yarn-nix.sh
 create mode 100644 pkgs/tools/security/vault/yarn.nix

[nixlore: this patch is 495499 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
diff --git a/pkgs/tools/security/vault/update-yarn-nix.sh b/pkgs/tools/security/vault/update-yarn-nix.sh
diff --git a/pkgs/tools/security/vault/yarn.nix b/pkgs/tools/security/vault/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1b9f03accb49c6eec336b06804a2779e5bee4649.patch
