From: "Scott Trinh" <scott@scotttrinh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: Fix second instance of same typo
Date: Fri, 11 May 2018 14:42:59 +0000
Message-ID: <40357.patch.ce8738976686@nixpkgs.nixlore.dev>
In-Reply-To: <40357@nixpkgs.nixlore.dev>
References: <40357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40357/commits/ce87389766868d219815af42fa7b552671413e56
X-GitHub-Login: scotttrinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/configuration.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index 76c4e28b05da..c91f38f30930 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -416,7 +416,7 @@ cp ${myProfile} $out/etc/profile.d/my-profile.sh
         nox
         silver-searcher
       ];
-      pathsToLink = [ "/share/man" "/share/doc" /bin" "/etc" ];
+      pathsToLink = [ "/share/man" "/share/doc" "/bin" "/etc" ];
       extraOutputsToInstall = [ "man" "doc" ];
     };
   };
