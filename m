From: "Elan Kugelmass" <64796365+ekpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 11 May 2020 21:55:42 +0000
Message-ID: <87627.patch.b45ba12eeb49@nixpkgs.nixlore.dev>
In-Reply-To: <87627@nixpkgs.nixlore.dev>
References: <87627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87627/commits/b45ba12eeb4935ef1b46837bf057466ddda43e0e
X-GitHub-Login: ekpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/monitoring/cortex/cortextool.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/cortex/cortextool.nix b/pkgs/servers/monitoring/cortex/cortextool.nix
index 12ff1d51f5f6..8602277cda48 100644
--- a/pkgs/servers/monitoring/cortex/cortextool.nix
+++ b/pkgs/servers/monitoring/cortex/cortextool.nix
@@ -5,9 +5,9 @@ buildGoModule rec {
   version = "0.1.4";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
     owner = "grafana";
     repo = "cortextool";
+    rev = "v${version}";
     sha256 = "0p3g418bg6agk6manibazlb2rplv8253z5gka5nb37jvccz6k38v";
   };
 
@@ -31,4 +31,4 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ ekpdt ];
   };
-}
\ No newline at end of file
+}
