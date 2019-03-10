From: "Mikolaj Galkowski" <mikolaj.galkowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add tesq0
Date: Sun, 10 Mar 2019 02:20:31 +0000
Message-ID: <57201.patch.023b3a5730e8@nixpkgs.nixlore.dev>
In-Reply-To: <57201@nixpkgs.nixlore.dev>
References: <57201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57201/commits/023b3a5730e8354b869d61c16c42fa729adc4125
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index be1a9e1ae521..e19cde93ae43 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5461,4 +5461,9 @@
     github = "freezeboy";
     name = "freezeboy";
   };
+  tesq0 = {
+  	email = "mikolaj.galkowski@gmail.com";
+    github = "tesq0";
+    name = "Mikolaj Galkowski";
+	};
 }
