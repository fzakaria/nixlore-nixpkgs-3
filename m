From: "Rakesh4G" <rakeshgupta4u@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Corrected syntax error bug during rebase
Date: Mon, 19 Aug 2019 11:02:06 +0000
Message-ID: <66900.patch.688e37560f94@nixpkgs.nixlore.dev>
In-Reply-To: <66900@nixpkgs.nixlore.dev>
References: <66900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66900/commits/688e37560f94ed414749aa53f7278b9dc0ee5b9e
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bec3aed43371..5341db1da113 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7007,7 +7007,6 @@
     githubId = 2130305;
     name = "Marek Fajkus";
   };
-
   melling = {
     email = "mattmelling@fastmail.com";
     github = "mattmelling";
@@ -7019,7 +7018,7 @@
     github = "wd15";
     githubId = 1986844;
     name = "Daniel Wheeler";
-
+  };
   Rakesh4G = {
     email = "rakeshgupta4u@gmail.com";
     github = "Rakesh4G";
