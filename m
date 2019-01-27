From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] git-town: init at 7.2.0 add allonsy as maintainer
Date: Sun, 27 Jan 2019 21:37:14 +0000
Message-ID: <54732.patch.ee312afb2a70@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/ee312afb2a70062e191ac30bd1bd683858902724
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 38037c22b37f..3e8b659093b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -236,6 +236,11 @@
     email = "nix-commits@lists.science.uu.nl";
     name = "Nix Committers";
   };
+  allonsy = {
+    email = "linuxbash8@gmail.com";
+    name = "Alec Snyder";
+    github = "allonsy";
+  };
   alunduil = {
     email = "alunduil@gmail.com";
     github = "alunduil";
