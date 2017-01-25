From: "oleks" <oleks@oleks.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add EUPL v1.1
Date: Wed, 25 Jan 2017 22:09:04 +0000
Message-ID: <22148.patch.88f344a0f9c6@nixpkgs.nixlore.dev>
In-Reply-To: <22148@nixpkgs.nixlore.dev>
References: <22148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22148/commits/88f344a0f9c605c27a76884469c59b1d8c31e8c6
X-GitHub-Login: oleks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index e5784ce22022..e45c09696498 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -191,6 +191,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     free = false;
   };
 
+  eupl11 = {
+    fullName = "EUPL v1.1";
+    url = https://joinup.ec.europa.eu/community/eupl/og_page/european-union-public-licence-eupl-v11;
+  };
+
   fdl12 = spdx {
     spdxId = "GFDL-1.2";
     fullName = "GNU Free Documentation License v1.2";
