From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/74] ao3downloader: add sempiternal-aurora to maintainers
Date: Thu, 31 Dec 2026 04:00:40 +0000
Message-ID: <609704.patch.f18d982db5a7@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/f18d982db5a798411c865eb4a1e9fc6559a15727
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
