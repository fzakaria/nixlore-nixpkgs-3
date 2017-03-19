From: "Shane Pearlman" <shanemikel1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-diff.sh maintainer script: update usage message for new flags
Date: Sun, 19 Mar 2017 23:36:48 +0000
Message-ID: <24089.patch.a31041a1b999@nixpkgs.nixlore.dev>
In-Reply-To: <24089@nixpkgs.nixlore.dev>
References: <24089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24089/commits/a31041a1b999a7132ec97b57d08b060ec7c7950d
X-GitHub-Login: shanemikel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nix-diff.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
index 9e85b116bc92..0c65e29cf435 100755
--- a/maintainers/scripts/nix-diff.sh
+++ b/maintainers/scripts/nix-diff.sh
@@ -23,7 +23,7 @@
 
 usage() {
     cat <<EOF
-usage: nix-diff.sh [-h] [-p profile | -s] [range]
+usage: nix-diff.sh [-h | [-p profile | -s] [-q] [-l] [range]]
 -h:         print this message before exiting
 -q:         list the derivations installed in the parent generation
 -l:         diff every available intermediate generation between parent and
