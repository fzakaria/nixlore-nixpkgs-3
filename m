From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: mfirstuc: init at 2.02
Date: Mon, 30 May 2016 12:14:00 +0000
Message-ID: <15829.patch.ac25d92ac34c@nixpkgs.nixlore.dev>
In-Reply-To: <15829@nixpkgs.nixlore.dev>
References: <15829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15829/commits/ac25d92ac34c03b24fcce150716c189782d99a5a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive-new/pkgs.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
index aa0e4690248c..2ac6cfce99b4 100644
--- a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
+++ b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
@@ -5438,6 +5438,7 @@ tl: { # no indentation
   deps."menukeys" = tl."menukeys";
   deps."method" = tl."method";
   deps."metre" = tl."metre";
+  deps."mfirstuc" = tl."mfirstuc";
   deps."mftinc" = tl."mftinc";
   deps."midpage" = tl."midpage";
   deps."minibox" = tl."minibox";
@@ -14866,6 +14867,14 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "2.5a";
 };
+"mfirstuc" = {
+  stripPrefix = 0;
+  md5.run = "73871f101c1139846cd2993910333dd1";
+  md5.doc = "aaa0350edb2a6d1ab18246284ecd6ebe";
+  md5.source = "2780f59815ed74b79006057724eb8d9e";
+  hasRunfiles = true;
+  version = "2.02";
+};
 "mflogo" = {
   stripPrefix = 0;
   md5.run = "7df49089883ed85bbef565ea548848b2";
