From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] virtualbox: remove upstream-info.json as it is no longer used
Date: Sun, 29 Jan 2017 18:14:28 +0000
Message-ID: <22274.patch.a621e46a9695@nixpkgs.nixlore.dev>
In-Reply-To: <22274@nixpkgs.nixlore.dev>
References: <22274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22274/commits/a621e46a9695b0c6fc35ef29f272a9d32910420a
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We keep the script as it might be useful in the future.

(cherry picked from commit 5ca3a7e56f8b508e513b381b4d62a0682ae94bfa)
---
 .../virtualization/virtualbox/upstream-info.json          | 8 --------
 1 file changed, 8 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/virtualbox/upstream-info.json

diff --git a/pkgs/applications/virtualization/virtualbox/upstream-info.json b/pkgs/applications/virtualization/virtualbox/upstream-info.json
deleted file mode 100644
index 8628751f2a18..000000000000
--- a/pkgs/applications/virtualization/virtualbox/upstream-info.json
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  "__NOTE": "Generated using update.py from the same directory.",
-  "extpack": "baddb7cc49224ecc1147f82d77fce2685ac39941ac9b0aac83c270dd6570ea85",
-  "extpackRev": "112924",
-  "guest": "1b206b76050dccd3ed979307230f9ddea79551e1c0aba93faee77416733cdc8a",
-  "main": "8267bb026717c6e55237eb798210767d9c703cfcdf01224d9bc26f7dac9f228a",
-  "version": "5.1.14"
-}
