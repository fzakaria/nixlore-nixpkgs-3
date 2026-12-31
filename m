From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ao3downloader: add sempiternal-aurora to maintainers
Date: Thu, 31 Dec 2026 00:40:48 +0000
Message-ID: <609645.patch.f18d982db5a7@nixpkgs.nixlore.dev>
In-Reply-To: <609645@nixpkgs.nixlore.dev>
References: <609645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609645/commits/f18d982db5a798411c865eb4a1e9fc6559a15727
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231004048.wyiz3mA4HfTByfPoJxrQyjSkr0e-Ac82LQERTsq51dE@z>

---
 pkgs/by-name/ao/ao3downloader/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
index 65280dd424e3..b65480d491f7 100644
--- a/pkgs/by-name/ao/ao3downloader/package.nix
+++ b/pkgs/by-name/ao/ao3downloader/package.nix
@@ -50,6 +50,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "ao3downloader";
     homepage = "https://nianeyna.github.io/ao3downloader/";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.samasaur ];
+    maintainers = with lib.maintainers; [
+      samasaur
+      sempiternal-aurora
+    ];
   };
 })
