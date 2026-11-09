From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] nori-cli: fix package formatting
Date: Mon, 09 Nov 2026 19:17:00 +0000
Message-ID: <585652.patch.5ff5c458954e@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/5ff5c458954e569a9a6de88a21bf0302ceca6667
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191700.liuk0HWtoAz0XkouAKAj3DvcC21TpzTaHNXVlxIpagc@z>

---
 pkgs/by-name/no/nori-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
index 9398f46c3336..ebebbaf0aaf7 100644
--- a/pkgs/by-name/no/nori-cli/package.nix
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -71,8 +71,8 @@ buildFHSEnv (
     '';
 
     passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=v([\\d.]+)" ];
-  };
+      extraArgs = [ "--version-regex=v([\\d.]+)" ];
+    };
 
     meta = {
       maintainers = with lib.maintainers; [ juanqp07 ];
