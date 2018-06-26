From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: remove unused 2.26 patch series
Date: Tue, 26 Jun 2018 15:44:15 +0000
Message-ID: <42616.patch.d5de4a2529ca@nixpkgs.nixlore.dev>
In-Reply-To: <42616@nixpkgs.nixlore.dev>
References: <42616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42616/commits/d5de4a2529ca90fb779f828d3d439b0701f1730b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.26-115to131.diff.gz      | Bin 20022 -> 0 bytes
 .../libraries/glibc/2.26-75.patch.gz           | Bin 289084 -> 0 bytes
 .../libraries/glibc/2.26-75to115.diff.gz       | Bin 32865 -> 0 bytes
 3 files changed, 0 insertions(+), 0 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.26-115to131.diff.gz
 delete mode 100644 pkgs/development/libraries/glibc/2.26-75.patch.gz
 delete mode 100644 pkgs/development/libraries/glibc/2.26-75to115.diff.gz

[nixlore: this patch is 465241 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.26-115to131.diff.gz b/pkgs/development/libraries/glibc/2.26-115to131.diff.gz
diff --git a/pkgs/development/libraries/glibc/2.26-75.patch.gz b/pkgs/development/libraries/glibc/2.26-75.patch.gz
diff --git a/pkgs/development/libraries/glibc/2.26-75to115.diff.gz b/pkgs/development/libraries/glibc/2.26-75to115.diff.gz

The whole patch: https://github.com/NixOS/nixpkgs/commit/d5de4a2529ca90fb779f828d3d439b0701f1730b.patch
