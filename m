From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sbot: init at 9.4.2
Date: Wed, 11 Jan 2017 16:16:11 +0000
Message-ID: <21809.patch.b86b40d5d66d@nixpkgs.nixlore.dev>
In-Reply-To: <21809@nixpkgs.nixlore.dev>
References: <21809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21809/commits/b86b40d5d66df16fc1818601e2c33123b9d1e3ca
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sbot/default.nix |   738 +
 .../networking/sbot/generated.nix             | 11796 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     2 +
 3 files changed, 12536 insertions(+)
 create mode 100644 pkgs/applications/networking/sbot/default.nix
 create mode 100644 pkgs/applications/networking/sbot/generated.nix

[nixlore: this patch is 402981 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/sbot/default.nix b/pkgs/applications/networking/sbot/default.nix
diff --git a/pkgs/applications/networking/sbot/generated.nix b/pkgs/applications/networking/sbot/generated.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b86b40d5d66df16fc1818601e2c33123b9d1e3ca.patch
