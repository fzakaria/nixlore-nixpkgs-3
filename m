From: "Thilo Uttendorfer" <thilo.uttendorfer@allianz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus_2: 2.3.2 -> 2.4.3
Date: Tue, 09 Oct 2018 20:04:38 +0000
Message-ID: <48118.patch.471a5b455372@nixpkgs.nixlore.dev>
In-Reply-To: <48118@nixpkgs.nixlore.dev>
References: <48118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48118/commits/471a5b455372ecfb5d0cdf4e7d5daa9ceb36f9dc
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index b254b8470c42..2430a8cf1711 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -50,7 +50,7 @@ in rec {
   };
 
   prometheus_2 = generic {
-    version = "2.3.2";
-    sha256 = "09q3p3kvgrvgyfkkvpy2mmlr6jxzxad6nzjni3iycs4bahsxl27a";
+    version = "2.4.3";
+    sha256 = "1kci2zhh4ixil0b72d138vm8006y117mw51wsyz8j0gyy4180msj";
   };
 }
