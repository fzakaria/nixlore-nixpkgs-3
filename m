From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] no vscode specific files
Date: Tue, 17 Dec 2019 20:03:13 +0000
Message-ID: <75832.patch.96bdd3d835ee@nixpkgs.nixlore.dev>
In-Reply-To: <75832@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832/commits/96bdd3d835ee7e6bed5879b48f7e81bdb8cd1645
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .vscode/settings.json | 3 ---
 1 file changed, 3 deletions(-)
 delete mode 100644 .vscode/settings.json

diff --git a/.vscode/settings.json b/.vscode/settings.json
deleted file mode 100644
index c525fa8d6afa..000000000000
--- a/.vscode/settings.json
+++ /dev/null
@@ -1,3 +0,0 @@
-{
-  "nixEnvSelector.nixShellConfig": "NOT_MODIFIED_ENV"
-}
\ No newline at end of file
