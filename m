From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lab: manually fixup deps.nix to fix build (via 'replace' in go.mod)
Date: Wed, 13 Mar 2019 22:32:39 +0000
Message-ID: <57607.patch.ce6fada5082a@nixpkgs.nixlore.dev>
In-Reply-To: <57607@nixpkgs.nixlore.dev>
References: <57607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57607/commits/ce6fada5082ad0ca6530ef02599dd5549b285ebd
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/lab/deps.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/lab/deps.nix b/pkgs/applications/version-management/git-and-tools/lab/deps.nix
index 2833fb906a99..c0526595d4fa 100644
--- a/pkgs/applications/version-management/git-and-tools/lab/deps.nix
+++ b/pkgs/applications/version-management/git-and-tools/lab/deps.nix
@@ -301,9 +301,9 @@
     goPackagePath = "github.com/spf13/cobra";
     fetch = {
       type = "git";
-      url = "https://github.com/spf13/cobra";
-      rev = "615425954c3b";
-      sha256 = "01zsislgc72j86a1zq7xs7xj3lvxjjviz4lgn4144jzgppwanpk6";
+      url = "https://github.com/rsteube/cobra";
+      rev = "v0.0.1-zsh-completion-custom";
+      sha256 = "0l0c9p5pdv3fq27ich4psaffivwv43acknqnzyql3bgx08vhnsxd";
     };
   }
   {
