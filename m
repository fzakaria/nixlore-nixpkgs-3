From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus_2: 2.8.1 -> 2.9.1
Date: Tue, 23 Apr 2019 22:52:00 +0000
Message-ID: <60129.patch.de33515faf75@nixpkgs.nixlore.dev>
In-Reply-To: <60129@nixpkgs.nixlore.dev>
References: <60129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60129/commits/de33515faf75c0ad2c5fe4e451c4b5185426a9be
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index 548049cdac5d..034980d9adfd 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -48,7 +48,7 @@ in rec {
   };
 
   prometheus_2 = buildPrometheus {
-    version = "2.8.1";
-    sha256 = "0x8w0qdh4lcf19nmdlhvgzpy08c2a932d3k49cjwhi5npcsf858n";
+    version = "2.9.1";
+    sha256 = "1r08kwqhqzgzh5avhj6c4cr7gwykq4bi60jsjrvj6p49biyij2ra";
   };
 }
