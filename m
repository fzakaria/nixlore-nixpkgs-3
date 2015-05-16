From: "Paulus Esterhazy" <pesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add Jekyll maintainer
Date: Sat, 16 May 2015 17:57:05 +0000
Message-ID: <7856.patch.89a58c9e05ce@nixpkgs.nixlore.dev>
In-Reply-To: <7856@nixpkgs.nixlore.dev>
References: <7856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7856/commits/89a58c9e05cea87bb416563d1f6307e3e27818fb
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       | 1 +
 pkgs/applications/misc/jekyll/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d4fda831d594..a7e8b331e988 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -153,6 +153,7 @@
   paholg = "Paho Lurie-Gregg <paho@paholg.com>";
   pakhfn = "Fedor Pakhomov <pakhfn@gmail.com>";
   pashev = "Igor Pashev <pashev.igor@gmail.com>";
+  pesterhazy = "Paulus Esterhazy <pesterhazy@gmail.com>";
   phausmann = "Philipp Hausmann <nix@314.ch>";
   philandstuff = "Philip Potter <philip.g.potter@gmail.com>";
   phreedom = "Evgeny Egorochkin <phreedom@yandex.ru>";
diff --git a/pkgs/applications/misc/jekyll/default.nix b/pkgs/applications/misc/jekyll/default.nix
index 9c0ef01e7404..cc1d4e7c6592 100644
--- a/pkgs/applications/misc/jekyll/default.nix
+++ b/pkgs/applications/misc/jekyll/default.nix
@@ -14,7 +14,7 @@ bundlerEnv {
     description = "Simple, blog aware, static site generator";
     homepage    =  http://jekyllrb.com/;
     license     = with licenses; mit;
-    # maintainers = with maintainers; [ offline ];
+    maintainers = with maintainers; [ pesterhazy ];
     platforms   = platforms.unix;
   };
 }
