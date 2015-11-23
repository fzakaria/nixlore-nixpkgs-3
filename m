From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed typo.
Date: Mon, 23 Nov 2015 08:23:28 +0000
Message-ID: <11218.patch.8bc4cd5076ff@nixpkgs.nixlore.dev>
In-Reply-To: <11218@nixpkgs.nixlore.dev>
References: <11218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11218/commits/8bc4cd5076ffa8ac80047f2072c51a5eea62d64a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 6bb1002a4c67..c3a32487ecd2 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -260,10 +260,10 @@ executed and in what order:
       <para>Specifies the phases.  You can change the order in which
       phases are executed, or add new phases, by setting this
       variable.  If it’s not set, the default value is used, which is
-      <literal>$prePhases unpackPhase patchPhase $preConfigurePhases
-      configurePhase $preBuildPhases buildPhase checkPhase
-      $preInstallPhases installPhase fixupPhase $preDistPhases
-      distPhase $postPhases</literal>.
+      <literal>prePhases unpackPhase patchPhase preConfigurePhases
+      configurePhase preBuildPhases buildPhase checkPhase
+      preInstallPhases installPhase fixupPhase preDistPhases
+      distPhase postPhases</literal>.
       </para>
       
       <para>Usually, if you just want to add a few phases, it’s more
