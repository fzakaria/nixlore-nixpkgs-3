From: "Meghan Denny" <hello@nektro.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: fix formatting in README for previously malformed html
Date: Sun, 27 Dec 2026 06:59:19 +0000
Message-ID: <607938.patch.cc111a31a111@nixpkgs.nixlore.dev>
In-Reply-To: <607938@nixpkgs.nixlore.dev>
References: <607938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607938/commits/cc111a31a11175a93b3fafe065482038c4591b83
X-GitHub-Login: nektro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rke2/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
index 1b89b740d370..24d3ff51a21a 100644
--- a/pkgs/applications/networking/cluster/rke2/README.md
+++ b/pkgs/applications/networking/cluster/rke2/README.md
@@ -115,7 +115,7 @@ respective package block.
 ```
 
 > [!NOTE]
-> Remember to add "Not-cherry-picked-because: <reason>" in the commit message for commits on stable
+> Remember to add "Not-cherry-picked-because: \<reason>" in the commit message for commits on stable
 > that are not cherry picked.
 
 #### Additional Resources
