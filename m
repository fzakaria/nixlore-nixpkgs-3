From: "Scott Trinh" <scott@scotttrinh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix small typo in configuration documentation
Date: Fri, 11 May 2018 14:42:58 +0000
Message-ID: <40357.patch.a93a5846a54b@nixpkgs.nixlore.dev>
In-Reply-To: <40357@nixpkgs.nixlore.dev>
References: <40357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40357/commits/a93a5846a54b924d674822e631f262f744619a56
X-GitHub-Login: scotttrinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed this small typo while reading through the docs.
---
 doc/configuration.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index 4411b4844e99..76c4e28b05da 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -378,7 +378,7 @@
     myPackages = pkgs.buildEnv {
       name = "my-packages";
       paths = [ aspell bc coreutils ffmpeg nixUnstable emscripten jq nox silver-searcher ];
-      pathsToLink = [ "/share/man" "/share/doc" /bin" ];
+      pathsToLink = [ "/share/man" "/share/doc" "/bin" ];
       extraOutputsToInstall = [ "man" "doc" ];
     };
   };
