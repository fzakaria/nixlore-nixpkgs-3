From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prometheus-dnssec-exporter: add weriomat to maintainers
Date: Thu, 31 Dec 2026 08:25:11 +0000
Message-ID: <609743.patch.30cbcf35a661@nixpkgs.nixlore.dev>
In-Reply-To: <609743@nixpkgs.nixlore.dev>
References: <609743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609743/commits/30cbcf35a6613b1dc83f2bc69a856c53a2256d9f
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231082511.6WdkaPRfJNxhNoiVWVpbUtdvgL4_OiIHmjOwSlEyIMM@z>

---
 pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
index 063ea2fd0304..9014d4e7f631 100644
--- a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
@@ -27,7 +27,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/chrj/prometheus-dnssec-exporter";
     changelog = "https://github.com/chrj/prometheus-dnssec-exporter/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ swendel ];
+    maintainers = with lib.maintainers; [
+      swendel
+      weriomat
+    ];
     mainProgram = "prometheus-dnssec-exporter";
   };
 })
