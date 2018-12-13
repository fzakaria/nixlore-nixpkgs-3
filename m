From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update doc/stdenv.xml
Date: Thu, 13 Dec 2018 16:24:16 +0000
Message-ID: <51950.patch.694d32f47df9@nixpkgs.nixlore.dev>
In-Reply-To: <51950@nixpkgs.nixlore.dev>
References: <51950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51950/commits/694d32f47df99620e5c653de252dc9d3555924bd
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: guibou <guillaum.bouchard@gmail.com>
---
 doc/stdenv.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index de2bf00e0623..c54901a93ebf 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -2500,7 +2500,7 @@ addEnvHooks "$hostOffset" myBashFunction
      <listitem>
       <para>
        This hook will make a build pause instead of stopping when a failure
-       happen. It prevents nix from cleaning up the build environment immediatly and
+       happen. It prevents nix from cleaning up the build environment immediately and
        allows the user to attach to a build environment using the
        <command>cntr</command> command. On build error it will print the
        instruction that are neccessary for <command>cntr</command>. Installing
