From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prometheus-borgmatic-exporter: add weriomat to maintainers
Date: Sun, 27 Dec 2026 21:09:12 +0000
Message-ID: <608222.patch.6a61bd5883d8@nixpkgs.nixlore.dev>
In-Reply-To: <608222@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222/commits/6a61bd5883d83ad534f98613de18226e00121393
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227210912.lcEGzceeAO8IRQ_rZ71DdW0LLnQzCUmgkxDQEG-fOiI@z>

---
 pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
index 9d28ba3cacc5..f282e95d62cd 100644
--- a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
@@ -51,7 +51,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/maxim-mityutko/borgmatic-exporter";
     changelog = "https://github.com/maxim-mityutko/borgmatic-exporter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ flandweber ];
+    maintainers = with lib.maintainers; [
+      flandweber
+      weriomat
+    ];
     mainProgram = "borgmatic-exporter";
     platforms = lib.platforms.unix;
   };
