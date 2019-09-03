From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/81] Revert "style: move toc on left"
Date: Tue, 03 Sep 2019 17:41:56 +0000
Message-ID: <68020.patch.33ff288af9c7@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/33ff288af9c7699c45b07ffe01a23b0c725ed62d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just busted!

This reverts commit 76932b6f3d023537112fc7d9e7754567a61d12c8.
---
 doc/style.css | 2 --
 1 file changed, 2 deletions(-)

diff --git a/doc/style.css b/doc/style.css
index aca550e54b30..474dd32e3fb1 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -206,8 +206,6 @@ a:visited { color: #002a6a; }
 
 div.toc
 {
-    width: 25%;
-    float: left;
     font-size: 90%;
 }
 
