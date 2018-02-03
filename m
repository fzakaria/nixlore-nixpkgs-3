From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] header: pre
Date: Sat, 03 Feb 2018 15:38:03 +0000
Message-ID: <34558.patch.133f374ba434@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/133f374ba4346e264a7e5a0f5b84dc3207e4f8e2
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doxygen/header.html | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/doxygen/header.html b/doxygen/header.html
index 7863911c9d9f..3cd1b7c0f822 100644
--- a/doxygen/header.html
+++ b/doxygen/header.html
@@ -24,12 +24,16 @@
         <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.1/css/bootstrap.min.css">
         <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.1/js/bootstrap.min.js"></script>
         <script type="text/javascript" src="$relpath^doxy-boot.js"></script>
+        <link href="https://nixos.org/css/nixos-site.css" rel="stylesheet" type="text/css"/>
     </head>
     <body>
         <nav class="navbar navbar-default" role="navigation">
             <div class="container">
+                    
                 <div class="navbar-header">
-                    <a class="navbar-brand">$projectname $projectnumber</a>
+                        <img src="https://nixos.org/logo/nix-wiki.png" alt="NixOS" class="logo">Nixpkgs
+
+                    <!-- <a class="navbar-brand">$projectname $projectnumber</a> -->
                 </div>
             </div>
         </nav>
