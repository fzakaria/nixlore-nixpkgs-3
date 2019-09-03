From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/81] style: move toc on left
Date: Tue, 03 Sep 2019 17:41:54 +0000
Message-ID: <68020.patch.d266bb9b099b@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/d266bb9b099b207a361e1bce3f2caef482e502bd
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/style.css b/doc/style.css
index 474dd32e3fb1..aca550e54b30 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -206,6 +206,8 @@ a:visited { color: #002a6a; }
 
 div.toc
 {
+    width: 25%;
+    float: left;
     font-size: 90%;
 }
 
