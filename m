From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: update mvnHashes after maven version bump
Date: Thu, 10 Dec 2026 15:34:09 +0000
Message-ID: <600379.patch.c000107541de@nixpkgs.nixlore.dev>
In-Reply-To: <600379@nixpkgs.nixlore.dev>
References: <600379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600379/commits/c000107541de4c4c6c39f74af40a096b7af3e872
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153409.s4tr1kdLmYbnUO1OTfo5x0YlmB2KUESnZzYWai-gldc@z>

---
 pkgs/by-name/an/anyk/package.nix                            | 2 +-
 pkgs/by-name/ap/apgdiff/package.nix                         | 2 +-
 pkgs/by-name/by/bytecode-viewer/package.nix                 | 2 +-
 pkgs/by-name/ce/certificate-ripper/package.nix              | 2 +-
 pkgs/by-name/cf/cfr/package.nix                             | 2 +-
 pkgs/by-name/ch/checkstyle/package.nix                      | 2 +-
 pkgs/by-name/co/commafeed/package.nix                       | 2 +-
 pkgs/by-name/co/convertwithmoss/package.nix                 | 2 +-
 pkgs/by-name/cr/cratedb/package.nix                         | 2 +-
 pkgs/by-name/cr/cryptomator-cli/package.nix                 | 2 +-
 pkgs/by-name/cr/cryptomator/package.nix                     | 2 +-
 pkgs/by-name/de/dependency-track/package.nix                | 2 +-
 pkgs/by-name/di/digital/package.nix                         | 2 +-
 pkgs/by-name/ex/exificient/package.nix                      | 2 +-
 pkgs/by-name/fi/filius/package.nix                          | 2 +-
 pkgs/by-name/fo/fop/package.nix                             | 2 +-
 pkgs/by-name/fo/forge-mtg/package.nix                       | 2 +-
 pkgs/by-name/ge/gephi/package.nix                           | 2 +-
 .../ghidra-delinker-extension/binary-file-toolkit.nix       | 2 +-
 pkgs/by-name/gl/global-platform-pro/package.nix             | 2 +-
 pkgs/by-name/go/gol/package.nix                             | 2 +-
 pkgs/by-name/go/google-api-java-client/package.nix          | 2 +-
 pkgs/by-name/h2/h2/package.nix                              | 2 +-
 pkgs/by-name/ja/java-language-server/package.nix            | 2 +-
 pkgs/by-name/ja/jaxodraw/package.nix                        | 2 +-
 pkgs/by-name/jc/jchempaint/package.nix                      | 2 +-
 pkgs/by-name/jm/jmc2obj/package.nix                         | 2 +-
 pkgs/by-name/jo/jol/package.nix                             | 2 +-
 pkgs/by-name/jo/joularjx/package.nix                        | 2 +-
 pkgs/by-name/jp/jpmml-evaluator/package.nix                 | 2 +-
 pkgs/by-name/js/jsign/package.nix                           | 2 +-
 pkgs/by-name/ju/jugglinglab/package.nix                     | 2 +-
 pkgs/by-name/ke/keycloak-config-cli/package.nix             | 2 +-
 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix       | 2 +-
 .../ke/keycloak/keycloak-home-idp-discovery/default.nix     | 2 +-
 pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix    | 2 +-
 pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix          | 2 +-
 .../keycloak/keycloak-remember-me-authenticator/default.nix | 2 +-
 .../ke/keycloak/keycloak-restrict-client-auth/default.nix   | 2 +-
 .../ke/keycloak/keycloak-secrets-vault-provider/default.nix | 2 +-
 pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix      | 6 +++---
 pkgs/by-name/ko/kotlin-interactive-shell/package.nix        | 2 +-
 pkgs/by-name/le/lemminx/package.nix                         | 2 +-
 pkgs/by-name/li/lizzieyzy/package.nix                       | 2 +-
 pkgs/by-name/ma/mariadb-connector-java/package.nix          | 2 +-
 pkgs/by-name/me/megabasterd/package.nix                     | 2 +-
 pkgs/by-name/mm/mmj2/package.nix                            | 2 +-
 pkgs/by-name/mu/mustang-cli/package.nix                     | 2 +-
 pkgs/by-name/mv/mvnd/package.nix                            | 2 +-
 pkgs/by-name/ni/ninjabrain-bot/package.nix                  | 2 +-
 pkgs/by-name/ns/ns-usbloader/package.nix                    | 6 +++---
 pkgs/by-name/nz/nzbhydra2/package.nix                       | 2 +-
 pkgs/by-name/op/open-pdf-sign/package.nix                   | 2 +-
 pkgs/by-name/op/openapi-generator-cli/package.nix           | 2 +-
 pkgs/by-name/op/opendataloader-pdf/package.nix              | 2 +-
 pkgs/by-name/op/openrefine/package.nix                      | 2 +-
 pkgs/by-name/pd/pdfsam-basic/package.nix                    | 2 +-
 pkgs/by-name/po/polyglot/package.nix                        | 4 ++--
 pkgs/by-name/pr/protege/package.nix                         | 2 +-
 pkgs/by-name/qu/quark-goldleaf/package.nix                  | 2 +-
 pkgs/by-name/s3/s3proxy/package.nix                         | 2 +-
 pkgs/by-name/sc/scenebuilder/package.nix                    | 2 +-
 pkgs/by-name/sc/schemaspy/package.nix                       | 2 +-
 pkgs/by-name/se/secp256k1-jdk/package.nix                   | 2 +-
 pkgs/by-name/sl/slipstream/package.nix                      | 2 +-
 pkgs/by-name/so/sonar-scanner-cli/package.nix               | 2 +-
 pkgs/by-name/so/sonarlint-ls/package.nix                    | 2 +-
 pkgs/by-name/sp/sportstracker/package.nix                   | 2 +-
 pkgs/by-name/sq/sqlline/package.nix                         | 2 +-
 pkgs/by-name/sw/swagger-codegen3/package.nix                | 2 +-
 pkgs/by-name/ta/tabula-java/package.nix                     | 2 +-
 pkgs/by-name/ti/tika/package.nix                            | 6 +++---
 pkgs/by-name/ti/tinymediamanager/package.nix                | 2 +-
 pkgs/by-name/tr/trimmomatic/package.nix                     | 2 +-
 pkgs/by-name/tu/tuxguitar/package.nix                       | 2 +-
 pkgs/by-name/va/vatprism/package.nix                        | 4 ++--
 pkgs/by-name/ve/verapdf/package.nix                         | 2 +-
 pkgs/by-name/zx/zxing/package.nix                           | 2 +-
 78 files changed, 86 insertions(+), 86 deletions(-)

diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
index 9b24be850c45..cc4f30f12533 100644
--- a/pkgs/by-name/an/anyk/package.nix
+++ b/pkgs/by-name/an/anyk/package.nix
@@ -36,7 +36,7 @@ let
 
     src = lib.sources.sourceFilesBySuffices ./. [ "pom.xml" ];
 
-    mvnHash = "sha256-LuCWlC/0l0cOIZ17cVjROHZGInYxrTKzIqIWXQkTHy8=";
+    mvnHash = "sha256-qlh7YtePODuOa9l/57MDyNVNp7kacdYha22ocWXbla0=";
 
     installPhase = ''
       mkdir -p $out/share/java
diff --git a/pkgs/by-name/ap/apgdiff/package.nix b/pkgs/by-name/ap/apgdiff/package.nix
index 897f00514831..73fd8d6f4791 100644
--- a/pkgs/by-name/ap/apgdiff/package.nix
+++ b/pkgs/by-name/ap/apgdiff/package.nix
@@ -23,7 +23,7 @@ maven.buildMavenPackage rec {
       src/main/resources/cz/startnet/utils/pgdiff/Resources.properties
   '';
 
-  mvnHash = "sha256-xfXD/YnK3v++YJA6EJC/F7xz6G4J65gyB1Kf50Jsug4=";
+  mvnHash = "sha256-e0NkdkGRcgMmwFC0LM9/KLOLBh8y8x8EIj/f1+xbfOs=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
index a72f9fc4d7e1..2553f065fc74 100644
--- a/pkgs/by-name/by/bytecode-viewer/package.nix
+++ b/pkgs/by-name/by/bytecode-viewer/package.nix
@@ -37,7 +37,7 @@ maven.buildMavenPackage rec {
     ./make-deterministic.patch
   ];
 
-  mvnHash = "sha256-+WiBXQXHEj64RqMoH6pp8c5dHQYx61W3/BbJdWl+CFI=";
+  mvnHash = "sha256-WIBs8bBL78JKoRlbV/D68/G8ztdBjWWizdC4TbWQgiA=";
 
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
diff --git a/pkgs/by-name/ce/certificate-ripper/package.nix b/pkgs/by-name/ce/certificate-ripper/package.nix
index e2d89e98d61e..7b16e36c43e5 100644
--- a/pkgs/by-name/ce/certificate-ripper/package.nix
+++ b/pkgs/by-name/ce/certificate-ripper/package.nix
@@ -24,7 +24,7 @@ buildGraalvmNativeImage (finalAttrs: {
       ./pin-default-maven-plguin-versions.patch
     ];
 
-    mvnHash = "sha256-wgJpmOVheuU1ZEIq9lbX5KGJt5SKjjrXXISe7y/Wq8k=";
+    mvnHash = "sha256-fWIJm/gqvzM80Zo+S8V5Itia1G23oPwNb9nYyuQyQSk=";
 
     mvnParameters = lib.escapeShellArgs [
       # generate a singular .jar file
diff --git a/pkgs/by-name/cf/cfr/package.nix b/pkgs/by-name/cf/cfr/package.nix
index a0cf24f7a2bf..61157ad66807 100644
--- a/pkgs/by-name/cf/cfr/package.nix
+++ b/pkgs/by-name/cf/cfr/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage (finalAttrs: {
 
   mvnJdk = jdk11;
 
-  mvnHash = "sha256-qh8+OBInKVsgKfl/tIl/h0fwiLMXjW8YEF+xrEd2Xjw=";
+  mvnHash = "sha256-9Q7e9pXLP/wFUasWNJVGnlnyryRAy0/9NTQoIzLEDBE=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
index 68f7b189c168..2087660bcaa7 100644
--- a/pkgs/by-name/ch/checkstyle/package.nix
+++ b/pkgs/by-name/ch/checkstyle/package.nix
@@ -23,7 +23,7 @@ maven.buildMavenPackage (finalAttrs: {
     ./drop-nexus-codehaus-snapshot-plugin-repository.patch
   ];
 
-  mvnHash = "sha256-BYIFzshUGsQ+GD3EvTc6j9uZQ/8I3cPrlicCVYhSNrs=";
+  mvnHash = "sha256-z2yJkm+t3FLsMRrlF+pe/ZxwYZPGQ+ZP+q8cybqAbD0=";
 
   nativeBuildInputs = [
     maven
diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
index fe3e988295e3..7e83fea53675 100644
--- a/pkgs/by-name/co/commafeed/package.nix
+++ b/pkgs/by-name/co/commafeed/package.nix
@@ -57,7 +57,7 @@ maven.buildMavenPackage {
 
   pname = "commafeed";
 
-  mvnHash = "sha256-TVB2GmLTvKzbGDkH1kCLkjHKSf1o0jtRNtzfy8GlNNU=";
+  mvnHash = "sha256-FQ33QDtIwaXIPqDLyquG7ctoCnf78ug4SAT17niFtUY=";
   mvnJdk = jdk25;
 
   mvnParameters = lib.escapeShellArgs [
diff --git a/pkgs/by-name/co/convertwithmoss/package.nix b/pkgs/by-name/co/convertwithmoss/package.nix
index 412441849fc3..89c78a6e448a 100644
--- a/pkgs/by-name/co/convertwithmoss/package.nix
+++ b/pkgs/by-name/co/convertwithmoss/package.nix
@@ -23,7 +23,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-HfZSE5scIdzF0rIUaNpo+o2zTQCgEHisLv95pz/kLsU=";
   };
 
-  mvnHash = "sha256-Qo6bww4ZzqmntMQDo2jJGnGZ9pfvjq48Yv7phi3TCCs=";
+  mvnHash = "sha256-zxGkMfMlU+lrJzIcIBFBx9u/TVEeLG8t6wKQTFECLTA=";
   mvnJdk = jdk25;
 
   # date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z
diff --git a/pkgs/by-name/cr/cratedb/package.nix b/pkgs/by-name/cr/cratedb/package.nix
index 9bb23f1c090c..7a0c9f674263 100644
--- a/pkgs/by-name/cr/cratedb/package.nix
+++ b/pkgs/by-name/cr/cratedb/package.nix
@@ -33,7 +33,7 @@ maven.buildMavenPackage {
     (replaceVars ./fix-poms.patch { inherit jdk; })
   ];
 
-  mvnHash = "sha256-HK0eYYbdaM3ur/oFSaBO9B7+pgcINdkXANwb018gg5M=";
+  mvnHash = "sha256-fYZKKuy4T6tdv3Go6DmpGVOiAmsa3F7qv8S1MdHOqoI=";
   mvnJdk = jdk;
   mvnParameters = "-DskipTests";
 
diff --git a/pkgs/by-name/cr/cryptomator-cli/package.nix b/pkgs/by-name/cr/cryptomator-cli/package.nix
index f9395dcbd7a7..9c68872f3305 100644
--- a/pkgs/by-name/cr/cryptomator-cli/package.nix
+++ b/pkgs/by-name/cr/cryptomator-cli/package.nix
@@ -27,7 +27,7 @@ maven.buildMavenPackage rec {
 
   mvnJdk = jdk;
   mvnParameters = "-Dmaven.test.skip=true";
-  mvnHash = "sha256-ktG/y+m63Yb75X1RlOt1WjmyyWlu88YGta5cdUtNvIE=";
+  mvnHash = "sha256-1/xjSNZf/UVjJc35MClOMxYOhA46SDXecsplMlOX+kw=";
 
   env = {
     APP_VERSION = version;
diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 10ce29bb5b0d..8f3f77d39111 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -29,7 +29,7 @@ maven.buildMavenPackage rec {
 
   mvnJdk = jdk;
   mvnParameters = "-Dmaven.test.skip=true -Plinux";
-  mvnHash = "sha256-Q+ZAQnIMcp5RAIhQqJGnFLluoe5B3RZbT4YLIuzqOe8=";
+  mvnHash = "sha256-5L2wtLqyYV/8OJlWv+tb4Eo2w2uG/upLGJQFcreqmYQ=";
   mvnFetchExtraArgs.env = {
     inherit (env) SOURCE_DATE_EPOCH;
   };
diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
index ae9a1e6fe1a7..b4267c34c8b4 100644
--- a/pkgs/by-name/de/dependency-track/package.nix
+++ b/pkgs/by-name/de/dependency-track/package.nix
@@ -80,7 +80,7 @@ maven.buildMavenPackage rec {
   '';
 
   mvnJdk = jre_headless;
-  mvnHash = "sha256-+/He+ZWDIlvQ+Bp8H8VTWbliCRcZqMmNsE3mGYY36T0=";
+  mvnHash = "sha256-EpmBaTzCCVN1NAthQjkpQSu7JUT4g8oy5w2rM4baU70=";
   manualMvnArtifacts = [
     "com.coderplus.maven.plugins:copy-rename-maven-plugin:1.0.1"
     # added to saticfy protobuf compiler plugin dependency resolving
diff --git a/pkgs/by-name/di/digital/package.nix b/pkgs/by-name/di/digital/package.nix
index 97f230ddca29..146a7ccb8781 100644
--- a/pkgs/by-name/di/digital/package.nix
+++ b/pkgs/by-name/di/digital/package.nix
@@ -32,7 +32,7 @@ maven.buildMavenPackage (finalAttrs: {
   # (see https://github.com/hneemann/Digital/issues/289#issuecomment-513721481)
   # Also use the v0.31 commit date as a build and output timestamp.
   mvnParameters = "-Pno-git-rev -Dgit.commit.id.describe=v${finalAttrs.version} -Dproject.build.outputTimestamp=2024-09-03T14:02:31+02:00 -DbuildTimestamp=2024-09-03T14:02:31+02:00";
-  mvnHash = "sha256-g6gev7ZVhQSzPgUj496E/QjQnQ3rIcBq4o8a/r5x8FA=";
+  mvnHash = "sha256-sRe83Sjn94W2++PTMGd0hgBPVk22cEFMFmqLrBFmaGY=";
 
   # SVG export and shape tests need AWT, missing from maven's default jdk_headless
   mvnJdk = jdk;
diff --git a/pkgs/by-name/ex/exificient/package.nix b/pkgs/by-name/ex/exificient/package.nix
index 0a4487b0a9d5..c1bb26917eef 100644
--- a/pkgs/by-name/ex/exificient/package.nix
+++ b/pkgs/by-name/ex/exificient/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-XrlZQf2BamYw8u1S2qQ6jV9mgyCEjBxKqPZCXMJzXmc=";
   };
 
-  mvnHash = "sha256-H2W0+2mcxmf27apiyXFBxCt/p3t9eG0U276hxvTWwFs=";
+  mvnHash = "sha256-AFzLwsn9B/Ebjs7VWfjo5OC8jlTF0PmnYei4b+feGtk=";
 
   mvnParameters = "package assembly:single -Dmaven.test.skip=true";
 
diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
index 806935be79bb..cbd5f55bfd25 100644
--- a/pkgs/by-name/fi/filius/package.nix
+++ b/pkgs/by-name/fi/filius/package.nix
@@ -19,7 +19,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-LXedyREtdinbxwg4CiC2ei7w5v/bZp8H6vwwHQ3GTwg=";
   };
 
-  mvnHash = "sha256-PDBVNU07kCyulPZ3EFUS+RvnLxT/YpNara7RRm4npRM=";
+  mvnHash = "sha256-fyafdyz3ugdGAZqKflEL/YfLowzWVGE2xUjWMUdPTLQ=";
   mvnParameters = "-Plinux";
 
   # tests want to create an X11 window which isn't often feasible
diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
index 4fdb8b5fef94..bbe3e3021eae 100644
--- a/pkgs/by-name/fo/fop/package.nix
+++ b/pkgs/by-name/fo/fop/package.nix
@@ -30,7 +30,7 @@ maven.buildMavenPackage (finalAttrs: {
 
   patches = [ ./fix-maven-plugin-versions.patch ];
 
-  mvnHash = "sha256-Mhp9/i80NlaQYcEOOxkOyXUGEsGDnQISyaXg9kfW+Sc=";
+  mvnHash = "sha256-GtagrN/B/SBosg0FPoc3c6q9cjlyZP/1He9H3bsfgfw=";
 
   buildOffline = true;
   doCheck = false;
diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index 1af3ea68a71e..c8dc08d01a4b 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -33,7 +33,7 @@ maven.buildMavenPackage {
   pname = "forge-mtg";
   inherit version src patches;
 
-  mvnHash = "sha256-Dek7HJ89eOx7Yu+X76uAddyd2v7Y0Lre767F5gWTuIY=";
+  mvnHash = "sha256-DFGH6wDM4Ki4zpL21ruWSASgj6Qd+UFHvoVOfAswWDU=";
 
   doCheck = false; # Needs a running Xorg
 
diff --git a/pkgs/by-name/ge/gephi/package.nix b/pkgs/by-name/ge/gephi/package.nix
index 8e31da607690..0d591a1218ef 100644
--- a/pkgs/by-name/ge/gephi/package.nix
+++ b/pkgs/by-name/ge/gephi/package.nix
@@ -19,7 +19,7 @@ maven.buildMavenPackage (finalAttrs: {
   };
 
   mvnJdk = jdk;
-  mvnHash = "sha256-z7i71feg66BEM1w8KcZrucQDi0sO2E2DrTS8OKF1yoA=";
+  mvnHash = "sha256-Jdcj7XIvi7562X7cpoIHOblDeVoGkdRZTdKPI9/ERro=";
 
   nativeBuildInputs = [ jdk ];
 
diff --git a/pkgs/by-name/gh/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix b/pkgs/by-name/gh/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
index e38420c5be1c..66fec1216e40 100644
--- a/pkgs/by-name/gh/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
@@ -14,7 +14,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-dhWBnieXVsFyBoaCBzQIVo7iLWrO6l5y0v1KK1xC/es=";
   };
 
-  mvnHash = "sha256-kMOrmkzLfe/V/boTkFKHcsom3A9GHWk5cuQ/AQ3f760=";
+  mvnHash = "sha256-CexBhTm00JVHchn9vz08QDd8VgeEiQJ5LFuo0wd6CEc=";
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/gl/global-platform-pro/package.nix b/pkgs/by-name/gl/global-platform-pro/package.nix
index bfc9b8316fab..a1bc7202aebf 100644
--- a/pkgs/by-name/gl/global-platform-pro/package.nix
+++ b/pkgs/by-name/gl/global-platform-pro/package.nix
@@ -37,7 +37,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk11;
-  mvnHash = "sha256-OigjEJm+HN3fl+QyIpj873QtfmRT4wWmr15v3isLrCY=";
+  mvnHash = "sha256-d6EOObdHZAbUKbH4NM+BfUQnR/4uCT3pOktz8PvuDv0=";
 
   nativeBuildInputs = [
     jdk11
diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
index 29efdc88e03f..34766cf598dd 100644
--- a/pkgs/by-name/go/gol/package.nix
+++ b/pkgs/by-name/go/gol/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-AnPm5Mooww9kAMWLnM36z8DVRGfIIEiqUE65tgNuKm8=";
   };
 
-  mvnHash = "sha256-2fKzWJWRUXSrrzycnS07tWBW8cUkc4SQ80OB7GG1Sdw=";
+  mvnHash = "sha256-1SPOnNedxm2dhSIn/xYm/Jo/k0U+IHxgRqNNa61Cq4s=";
   mvnParameters = "compile assembly:single -Dmaven.test.skip=true";
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/go/google-api-java-client/package.nix b/pkgs/by-name/go/google-api-java-client/package.nix
index afc2b1af1bec..62bfdf658e3a 100644
--- a/pkgs/by-name/go/google-api-java-client/package.nix
+++ b/pkgs/by-name/go/google-api-java-client/package.nix
@@ -54,7 +54,7 @@ maven.buildMavenPackage (finalAttrs: {
     "!google-api-client-android,!google-api-client-assembly"
   ];
 
-  mvnHash = "sha256-GISmBdRCS2nrKCaFNgWvDfrXUfvNWWHXDxqWhN7sAeU=";
+  mvnHash = "sha256-Mxy/AlS8iqfCBIr9E8zz9iNjfiGtaAMDNokdhgcSf6Y=";
 
   postPatch = ''
     p12="$(pwd)/google-api-client/src/main/resources/com/google/api/client/googleapis/google.p12"
diff --git a/pkgs/by-name/h2/h2/package.nix b/pkgs/by-name/h2/h2/package.nix
index fc20c72e456c..176e99dbf1d0 100644
--- a/pkgs/by-name/h2/h2/package.nix
+++ b/pkgs/by-name/h2/h2/package.nix
@@ -24,7 +24,7 @@ maven.buildMavenPackage (finalAttrs: {
   };
 
   mvnParameters = "-f h2/pom.xml";
-  mvnHash = "sha256-mAiLfTfAi6KhdmUdN3CMYjJWhXLhm3ttkojegWLtTFM=";
+  mvnHash = "sha256-6Kcg1VAilYfiQ5QZHXaJ1qVeobLTqIAslbUS1iXUjXU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/ja/java-language-server/package.nix b/pkgs/by-name/ja/java-language-server/package.nix
index 64d26ba9d252..37f22d0d9c83 100644
--- a/pkgs/by-name/ja/java-language-server/package.nix
+++ b/pkgs/by-name/ja/java-language-server/package.nix
@@ -32,7 +32,7 @@ maven.buildMavenPackage {
 
   mvnFetchExtraArgs.dontConfigure = true;
   mvnJdk = jdk25_headless;
-  mvnHash = "sha256-o+nCZKodwo6j7BKc1ID766j704b/tx2L2wn/Hwe0OEA=";
+  mvnHash = "sha256-0PZclD3cA9myWQ+y1b4hSkHQNjoYKPEqHpI0DqatD+Q=";
 
   nativeBuildInputs = [
     jdk25_headless
diff --git a/pkgs/by-name/ja/jaxodraw/package.nix b/pkgs/by-name/ja/jaxodraw/package.nix
index 150fd2e8170b..f8e1adbae398 100644
--- a/pkgs/by-name/ja/jaxodraw/package.nix
+++ b/pkgs/by-name/ja/jaxodraw/package.nix
@@ -31,7 +31,7 @@ maven.buildMavenPackage {
 
   mvnJdk = jdk;
   mvnParameters = "-PskipTests"; # Tests fail
-  mvnHash = "sha256-E2DRl3GZLc0PB6EzW4trk8pZilhJhinX8jXw8Z1oXbk=";
+  mvnHash = "sha256-NJYmzUrWBIUqSwBnhkASkae/cSErUh5p/znxTL5Gj0A=";
 
   nativeBuildInputs = [
     makeWrapper
diff --git a/pkgs/by-name/jc/jchempaint/package.nix b/pkgs/by-name/jc/jchempaint/package.nix
index b4b021071919..982f20a5a023 100644
--- a/pkgs/by-name/jc/jchempaint/package.nix
+++ b/pkgs/by-name/jc/jchempaint/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage {
     hash = "sha256-pcHX6PdnD/jkLxAMSV/Ts8VVrK9xy2NWiMVVJ7jTrQc=";
   };
 
-  mvnHash = "sha256-h7hglCc9SE/bmW5Ts8AUyVviBqO7JN8v6eXBZ43G8UQ=";
+  mvnHash = "sha256-UzvpLCygcE67FaHb5aoGghCseXmMRvfOaHpq5UfwvXQ=";
 
   nativeBuildInputs = [
     makeWrapper
diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
index 1448489599e2..debf1b859173 100644
--- a/pkgs/by-name/jm/jmc2obj/package.nix
+++ b/pkgs/by-name/jm/jmc2obj/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-3+vH1pGJ6I4oobb2vk+J5GrOQrSLNoCuBIC9OsWYCj0=";
   };
 
-  mvnHash = "sha256-hwmQVYByNwD7J17Wbj9E0Qd7QuQRg+365Ww8AoYgr6U=";
+  mvnHash = "sha256-Fld54ig8eDTxiudj30QtgqdrTaJ0gvhYS8akWhzE/Yw=";
 
   mvnParameters = "-Dmaven.gitcommitid.skip=true";
 
diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
index af923c8732d5..a3667dcdf34d 100644
--- a/pkgs/by-name/jo/jol/package.nix
+++ b/pkgs/by-name/jo/jol/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-ZJFuY2QYB8eUS3y3VRMGGwklCS93HHVkNe/dhyIx0SY=";
   };
 
-  mvnHash = "sha256-kcur8Va+krmZ99RJ8UJWl7/1YiiitaXvjwyDq5II7Wc=";
+  mvnHash = "sha256-PXrrd3FmVJ3QVmARvAjK6xZfjOq44z0UGM1WAmNl7vY=";
 
   # GraphLayoutImageTests need AWT, missing from maven's default jdk_headless
   mvnJdk = jdk;
diff --git a/pkgs/by-name/jo/joularjx/package.nix b/pkgs/by-name/jo/joularjx/package.nix
index a30f6fc719b1..7fa9098789ad 100644
--- a/pkgs/by-name/jo/joularjx/package.nix
+++ b/pkgs/by-name/jo/joularjx/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-hr8a3Qr1LdFfGBLVJVkm6hhCW7knG4VpXj7nCtcptuU=";
   };
 
-  mvnHash = "sha256-AZqYh7Qt+ReP04btjAxotFEG61L/QzmEjTyUSlrwu1g=";
+  mvnHash = "sha256-Fh8YhUihCp3Jhq2wm9jhwG5Z6zQKPhsruDbL1gv/Ef8=";
 
   mvnParameters = "-DskipTests -Dmaven.javadoc.skip=true";
 
diff --git a/pkgs/by-name/jp/jpmml-evaluator/package.nix b/pkgs/by-name/jp/jpmml-evaluator/package.nix
index d80c3d16d5a4..d17a7d5074bc 100644
--- a/pkgs/by-name/jp/jpmml-evaluator/package.nix
+++ b/pkgs/by-name/jp/jpmml-evaluator/package.nix
@@ -37,7 +37,7 @@ maven.buildMavenPackage (finalAttrs: {
         '<guava.version>33.5.0-jre</guava.version>'
   '';
 
-  mvnHash = "sha256-60qxDP2otbUxi0SQH9UxQRxAAK/RbUVgLmbrO/XqSz4=";
+  mvnHash = "sha256-2KKBrMtfQH1TEerBH04QhsOmcc+C/2rG9fgYN4LyozQ=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
diff --git a/pkgs/by-name/js/jsign/package.nix b/pkgs/by-name/js/jsign/package.nix
index 49c2a3cbf0fa..1e9387e4d091 100644
--- a/pkgs/by-name/js/jsign/package.nix
+++ b/pkgs/by-name/js/jsign/package.nix
@@ -26,7 +26,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-Eg23jy5K4F8pL0qqt7Ut/9NOXR9UfnQD7S7qtX9vAjk=";
   };
 
-  mvnHash = "sha256-51K3IuKiyJOK85/9MeYvFdbDsGr+XUObmYooTjJjSAE=";
+  mvnHash = "sha256-7zbP36O1QowKh10Q34fnHaDKVoyZt6I/RD/fuR8E/2Q=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
diff --git a/pkgs/by-name/ju/jugglinglab/package.nix b/pkgs/by-name/ju/jugglinglab/package.nix
index aafa0d9dd1dc..84b731fdbaa2 100644
--- a/pkgs/by-name/ju/jugglinglab/package.nix
+++ b/pkgs/by-name/ju/jugglinglab/package.nix
@@ -40,7 +40,7 @@ maven.buildMavenPackage rec {
       --replace-fail "/opt/juggling-lab/lib/Juggling_Lab.png" "jugglinglab"
   '';
 
-  mvnHash = "sha256-2F9FMCLHhBOvF4V3EYk0F1eFEPFgtQ/tgViqJ54DRgI=";
+  mvnHash = "sha256-MOQYlKyN8WRF1168yzU7qB0DWlGV8EOl632kAsSLCdQ=";
 
   # fix jar timestamps for reproducibility
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
diff --git a/pkgs/by-name/ke/keycloak-config-cli/package.nix b/pkgs/by-name/ke/keycloak-config-cli/package.nix
index 220519e9baf1..d3d7017265b7 100644
--- a/pkgs/by-name/ke/keycloak-config-cli/package.nix
+++ b/pkgs/by-name/ke/keycloak-config-cli/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-dSeLn9YaT0k6Mg8cxmoDoEtvjrzkyETvI4dt+q/Wj3A=";
   };
 
-  mvnHash = "sha256-8ZRh4cLYOD3V5ccv+Iv9ND7ctMhniGK4bAVeRriOqb8=";
+  mvnHash = "sha256-sFJxmV10sfrVf8LcIS0UVNIJyQH/4yBW5qfseR1xfhM=";
 
   # The pom.xml declares org.yaml:snakeyaml twice: once with a version and
   # once without. Maven >= 3.10 rejects duplicate dependencies as a model
diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index 3d84454b784d..5b9da87a59ea 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-z9+sHdAMyhTioygaa3Jduq5ZwRmGE/zX+fsO5c5gX5A=";
   };
 
-  mvnHash = "sha256-BQ4R9q04KQnE4cPIJWbbCKzg/SSTyKGwZLAgr5wtato=";
+  mvnHash = "sha256-Tc7HbVebT/8j5V7NpFdzHvGz9prIFUjMO7SHKFAZfk4=";
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix b/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
index 731a02f5edcc..3cdcdfc93c9e 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-EshNZ7COraluW7zyj6BB0yo390ms2nBbB7mCnKcOPtw=";
   };
 
-  mvnHash = "sha256-UcLHMd/AieezdJewXXMsd4ToZaNncHoeCt5ZU3BzF7w=";
+  mvnHash = "sha256-lQCR06gYKHmKJ76h77ZAF0DQvdnNyQgRs6Og+R8myhA=";
 
   # e2e tests need docker (testcontainers/selenium)
   mvnParameters = "-DskipTests";
diff --git a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
index 933be3168fc9..ffbda172f9c6 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-Qdi66Hnh6u1uQDRCphe23fWzZHl+n8+RTTquShusRoQ=";
   };
 
-  mvnHash = "sha256-DM5ZnE98r+IS78b30BO4pq9gqQAD9po+FPr1MuQES1Q=";
+  mvnHash = "sha256-lK2UqtgRXbMkvUv4BXUnmUnLjoeTwOx1EOC5mRM+WAo=";
 
   # skip the spotless git check and sandbox-incompatible unit tests
   mvnParameters = "-DskipTests -Dspotless.check.skip=true";
diff --git a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
index c087baeaa846..2f89ab7f3df1 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-/JYoZG7YZUCLi+ZTyRC0dtWt4EtfbqO4gTup/vXZphA=";
   };
 
-  mvnHash = "sha256-tNEH593YoDR7ZY6DPOIFFzTeY/hCXEzluv3ejle8VRw=";
+  mvnHash = "sha256-MkWeN4hdies6Vps4Zz6XIvBu3QouEQgKzdbSQV+0LXU=";
 
   # no .git present, so give buildnumber a fallback and skip the spotless check
   mvnParameters = "-Dmaven.buildNumber.revisionOnScmFailure=v${finalAttrs.version} -DskipTests -Dspotless.check.skip=true";
diff --git a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
index 2dc693c3996d..ffd1b7d1a736 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-zIFWbv02wbf3D6Weyc8N4YM+fFFxnve0ti5yS52KN3c=";
   };
 
-  mvnHash = "sha256-MZUqNASlU0IdMSvcqezr9Z2xmjbcl9jIw26teawolx4=";
+  mvnHash = "sha256-ePQAwb69fckRW86AwHI1vi8z1Hk2ZLz0vzEVb+U38Q0=";
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
index fc8ec65000e9..20ca7d72af3a 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
@@ -16,7 +16,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-QqTeR3h4I4G6yNZKgU8gsA9GZVyKRJAXx5Boydor2U8=";
   };
 
-  mvnHash = "sha256-YmNYCLthi3Lw2N6igF/5fAOWh6kc8lXuqPfisow/7x4=";
+  mvnHash = "sha256-HNrb9JcRa0E3KXsEqYEirPM+ooBzzdtJHrsoddtNzKU=";
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
index cae475cdb0ad..1d0de6f478db 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-7ttjTm3D+dDiw+00pK4yvDFNCuXFmapPKnOY7vfa2Ac=";
   };
 
-  mvnHash = "sha256-OWjY97aeRApZMQFXH0E+PcNJZIgEzYwp7K9Xsq3A6ho=";
+  mvnHash = "sha256-clIi7rZLwO3eCxthfXKlKmFxCQtY9OxuHwTVJRyspiU=";
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix b/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix
index 36e7f992e69b..7b49238efd67 100644
--- a/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix
+++ b/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix
@@ -21,9 +21,9 @@ maven.buildMavenPackage (finalAttrs: {
   mvnHash =
     let
       mvnHashes = {
-        "aarch64-darwin" = "sha256-wBflqfJlTZkSdLnM6BLh6y05maVRAAyXXwrHDarYYN0=";
-        "aarch64-linux" = "sha256-WOct8X9N9ToH0pQ7Ql/85pLVHNns1e5Jo+Oi0K3UKKs=";
-        "x86_64-linux" = "sha256-CTbdSww95kCUgrHmB5fQpR0pp+hvlM66/alm6VjiD1k=";
+        "aarch64-darwin" = "sha256-r0raW9lA4QNVw8TO6BWTGY7n5nH0d+rv7VD6zE84Xj8=";
+        "aarch64-linux" = "sha256-fhYw0FYOL7TC2lHZzUcKYJ+FdfVzkcx7ZldMWlcaCCw=";
+        "x86_64-linux" = "sha256-6c0TRrv9mK/cHcmu6gP0x2zx3rNcCgQ90iVXJgTYL84=";
       };
     in
     mvnHashes.${stdenv.hostPlatform.system}
diff --git a/pkgs/by-name/ko/kotlin-interactive-shell/package.nix b/pkgs/by-name/ko/kotlin-interactive-shell/package.nix
index 647acac36ce6..1d73f0d94e52 100644
--- a/pkgs/by-name/ko/kotlin-interactive-shell/package.nix
+++ b/pkgs/by-name/ko/kotlin-interactive-shell/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-3DTyo7rPswpEVzFkcprT6FD+ITGJ+qCXFKXEGoCK+oE=";
   };
 
-  mvnHash = "sha256-gTHydUMQMQ0vuPteeXc42Rp25lO6uwNu73c1R/5SxVI=";
+  mvnHash = "sha256-AEHnfBqGUqwDsjOTZCx7Lp2i8MW2GAT+GWj2G2x2sCU=";
   mvnParameters = "compile";
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index b56b9d5d2c2b..6c7f91cb9760 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -47,7 +47,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk_headless;
-  mvnHash = "sha256-iym/VVGoNV2+H39cdLNsRG6EElxfGGzytFAfrV+cFOY=";
+  mvnHash = "sha256-AuU64fDAgjQ40phPVolN0azC+t/CxSrEnYONe1f89qA=";
 
   # Disable gitcommitid plugin which needs a .git folder which we don't have.
   # Disable failing tests which either need internet access or are flaky.
diff --git a/pkgs/by-name/li/lizzieyzy/package.nix b/pkgs/by-name/li/lizzieyzy/package.nix
index 366dac15da2e..8fce4077ddf5 100644
--- a/pkgs/by-name/li/lizzieyzy/package.nix
+++ b/pkgs/by-name/li/lizzieyzy/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-CVRJww1wNO9Ofpq7tu1SpcNL0c4WryhbMeLr2vH6IjQ=";
   };
 
-  mvnHash = "sha256-jYUuPDox1aQrSWNdfOElPbYr59o31wefjfDivU5zwKc=";
+  mvnHash = "sha256-WpEDKOvsIz4OAQ4x7MyMnRPCwMLetSdqmtlAKgKX0UA=";
 
   nativeBuildInputs = [
     maven
diff --git a/pkgs/by-name/ma/mariadb-connector-java/package.nix b/pkgs/by-name/ma/mariadb-connector-java/package.nix
index 52f24263985b..e57c845bb57b 100644
--- a/pkgs/by-name/ma/mariadb-connector-java/package.nix
+++ b/pkgs/by-name/ma/mariadb-connector-java/package.nix
@@ -16,7 +16,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-ov/v/0MX+5Pvh8PbPNhDATksULCjgnvw867HXs1X+8U=";
   };
 
-  mvnHash = "sha256-tcUNqPNJQ61ZCesC6R3lEN4vnw4eqqHl17l1Nbw90uI=";
+  mvnHash = "sha256-LCaOL226UW1JOj4l6NWRRmsRRvYemz1dgQ2H4CES4i8=";
 
   mvnParameters = lib.escapeShellArgs [
     # Skip enrich-sbom: it needs the SBOM from makeBom, which Maven skips when offline
diff --git a/pkgs/by-name/me/megabasterd/package.nix b/pkgs/by-name/me/megabasterd/package.nix
index f26f8017d3f3..321257b15c81 100644
--- a/pkgs/by-name/me/megabasterd/package.nix
+++ b/pkgs/by-name/me/megabasterd/package.nix
@@ -16,7 +16,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-H3nW+phtT30nhKIBxlS3CAqVxFIWcBvStbNlnobWEiQ=";
   };
 
-  mvnHash = "sha256-8QtDidX3ClEJPpebHu7sW+qqFyefi9M2xJeuP9VI+ws=";
+  mvnHash = "sha256-gcTvvevhKUYdzh7hBmkVPndCYstnJpvYNzHSHT7p5K8=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/mm/mmj2/package.nix b/pkgs/by-name/mm/mmj2/package.nix
index c0c1b3a46111..afea2d428751 100644
--- a/pkgs/by-name/mm/mmj2/package.nix
+++ b/pkgs/by-name/mm/mmj2/package.nix
@@ -25,7 +25,7 @@ maven.buildMavenPackage {
     hash = "sha256-WYBrLY04+bJGzjRMs8LgHnI6lMRhQKyz15DIoLeiE2s=";
   };
 
-  mvnHash = "sha256-+RgNVTonrxwKlF/qZy1kA+hbcr0ylr8FjpvE0P0VwpM=";
+  mvnHash = "sha256-6i+XIDlJ9Dn8FG9JONBFbDfu8/BgfaEhyGOgwN6KMPM=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
index 867fa95bda79..4cf83a15dbbb 100644
--- a/pkgs/by-name/mu/mustang-cli/package.nix
+++ b/pkgs/by-name/mu/mustang-cli/package.nix
@@ -32,7 +32,7 @@ maven.buildMavenPackage (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  mvnHash = "sha256-CWG8KO9PxRyyIEpAwhQpCQk5pWa4+OLCzNhOVaGIkSA=";
+  mvnHash = "sha256-r+u4WB4VekqmJ990Iqk4E9n8kupWJ5psyN3ydxv/z/A=";
 
   nativeBuildInputs = [
     makeWrapper
diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
index 20ef5025f325..8b3c7047d206 100644
--- a/pkgs/by-name/mv/mvnd/package.nix
+++ b/pkgs/by-name/mv/mvnd/package.nix
@@ -31,7 +31,7 @@ maven.buildMavenPackage (finalAttrs: {
 
   # need graalvm at build-time for the `native-image` tool
   mvnJdk = graalvmPackages.graalvm-ce;
-  mvnHash = "sha256-HjpNumhGLz83YIzpjkodgtj74FkqLSEPZJ/4qCaMkgw=";
+  mvnHash = "sha256-2RhtK/WzIcKP35B0Wj+6HxGQwuW5yjmqmy/VPXGozHM=";
 
   nativeBuildInputs = [
     graalvmPackages.graalvm-ce
diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
index c51707ee4e41..d4ad89a9854e 100644
--- a/pkgs/by-name/ni/ninjabrain-bot/package.nix
+++ b/pkgs/by-name/ni/ninjabrain-bot/package.nix
@@ -47,7 +47,7 @@ maven.buildMavenPackage (finalAttrs: {
   };
 
   mvnParameters = "assembly:single";
-  mvnHash = "sha256-Zkw9kHMe2VNyHW/X6Xy0qvlibKPTV7pArA5M1YgnVLA=";
+  mvnHash = "sha256-aZwhtfwrEdtD81W8m06q9mDpSi6Cw/q/InqK3IA6yLo=";
 
   # UI tests need AWT, missing from maven's default jdk_headless
   mvnJdk = jdk;
diff --git a/pkgs/by-name/ns/ns-usbloader/package.nix b/pkgs/by-name/ns/ns-usbloader/package.nix
index 5bd96d90d767..57913e69361a 100644
--- a/pkgs/by-name/ns/ns-usbloader/package.nix
+++ b/pkgs/by-name/ns/ns-usbloader/package.nix
@@ -47,9 +47,9 @@ maven.buildMavenPackage (finalAttrs: {
   # JavaFX pulls in architecture dependent jar dependencies. :(
   # May be possible to unify these, but could lead to huge closure sizes.
   mvnHash = selectSystem {
-    x86_64-linux = "sha256-W6VIvpb1rkiIru24D2CqBdydlxl6bur+ZjkazATlUQ4=";
-    aarch64-linux = "sha256-US8a9IPRg16zGPPgU9Xy21I/fTsmX+jYCXbL12hwOMw=";
-    aarch64-darwin = "sha256-QtHDI2cnYzbCdjURu+/MX/k5YAMZ9WanqdL/wdbCDEE=";
+    x86_64-linux = "sha256-rwskSCxocEUv205x5xC8yJTQIXTcNOqdRj17T+Ej2zE=";
+    aarch64-linux = "sha256-CEXKFQyu2A7+zrBFsrtPSvV8gSAaXvuMpU7n3IfRYoA=";
+    aarch64-darwin = "sha256-xJiTi0PFS2t5GLtA5YYOSMsGPxd0hfEFyqMgGF9jEM4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index 6f06fb7f68c8..a4132db28240 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -75,7 +75,7 @@ maven.buildMavenPackage {
   pname = "nzbhydra2";
   inherit version src;
 
-  mvnHash = "sha256-GJD2qKvsPLh2PszoU5MiGVy2N6buFRInAymSgw3LSEw=";
+  mvnHash = "sha256-kRjRgsx+mkdr5amK94O2Okq+/kLMnyNLErtIFYbrsHY=";
 
   # The fetch runs core's tests too, and WebConfigurationTest needs the UI bundle on the classpath.
   mvnFetchExtraArgs.preBuild = ''
diff --git a/pkgs/by-name/op/open-pdf-sign/package.nix b/pkgs/by-name/op/open-pdf-sign/package.nix
index 36c952498686..9768588b30ce 100644
--- a/pkgs/by-name/op/open-pdf-sign/package.nix
+++ b/pkgs/by-name/op/open-pdf-sign/package.nix
@@ -26,7 +26,7 @@ maven.buildMavenPackage rec {
     sed -i '/dirtyQualifier/d' ./pom.xml
   '';
 
-  mvnHash = "sha256-66GWh9kNeBfWs/I+qSp7nFtmzG5aMrOJ4Q7D3d3bte8=";
+  mvnHash = "sha256-CIQF7FEGNB3LI4dz7mTJ95LmVLF6szP6Z17nR10/ftY=";
 
   # Disable test requires the network, we also set the version
   mvnParameters = lib.escapeShellArgs [
diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index a41b42ab7c86..464ea9735ffa 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -52,7 +52,7 @@ let
       })
     ];
 
-    mvnHash = "sha256-Ww7ir2YSARXAWiHzW+UZttjeMylCILkhLFFAwuhjB00=";
+    mvnHash = "sha256-saIG0mYUubDXCftEJuHgU7jl6WWcaH6/Sk5ja3uX9LY=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 
diff --git a/pkgs/by-name/op/opendataloader-pdf/package.nix b/pkgs/by-name/op/opendataloader-pdf/package.nix
index a9402b0f1d2e..7447c00f6cb8 100644
--- a/pkgs/by-name/op/opendataloader-pdf/package.nix
+++ b/pkgs/by-name/op/opendataloader-pdf/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/java";
 
-  mvnHash = "sha256-U3B8KxCna0V/WMbygd0BYoDcMTBhTHvVlDuISUwIdes=";
+  mvnHash = "sha256-l1U0bqvBsdD3WP5RneS4rLCaZ1ESle8OxTn9YMujmL4=";
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openrefine/package.nix b/pkgs/by-name/op/openrefine/package.nix
index f2ad7015c8c0..7360b9de2a59 100644
--- a/pkgs/by-name/op/openrefine/package.nix
+++ b/pkgs/by-name/op/openrefine/package.nix
@@ -54,7 +54,7 @@ maven.buildMavenPackage rec {
 
   mvnJdk = jdk;
   mvnParameters = "-pl !packaging";
-  mvnHash = "sha256-ub2ETaZ06tflEO1CI1phNydfM9VZrk1iaBB3eqJ62TY=";
+  mvnHash = "sha256-6SXWUC5qzO6rYh6YjongZHzMW6juCzqbJCKsnHECkqk=";
   mvnFetchExtraArgs.env = {
     inherit (env) SOURCE_DATE_EPOCH;
   };
diff --git a/pkgs/by-name/pd/pdfsam-basic/package.nix b/pkgs/by-name/pd/pdfsam-basic/package.nix
index 8c8b367bf593..d3318e50dd24 100644
--- a/pkgs/by-name/pd/pdfsam-basic/package.nix
+++ b/pkgs/by-name/pd/pdfsam-basic/package.nix
@@ -122,7 +122,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnParameters = "-Drelease -Dmaven.test.skip";
-  mvnHash = "sha256-W0RDSDcUYG2Pd11rf68o7X1BjMWk4SMwH1fFwWqd1Lg=";
+  mvnHash = "sha256-JloBa+JSvgfHOP5olwB6g9DOxe0Rm2XBlrbiKNlj6as=";
 
   # The mac profile declares exec-maven-plugin twice (jpackage and
   # notarize-dmg executions). Maven >= 3.10 rejects duplicate plugins as a
diff --git a/pkgs/by-name/po/polyglot/package.nix b/pkgs/by-name/po/polyglot/package.nix
index 47c4eaa02fe2..54b4f1127452 100644
--- a/pkgs/by-name/po/polyglot/package.nix
+++ b/pkgs/by-name/po/polyglot/package.nix
@@ -33,8 +33,8 @@ maven.buildMavenPackage rec {
 
   mvnHash =
     {
-      aarch64-linux = "sha256-dqPZ8rl8pThORywkOS8iWyPJJgwT7RdKcxeQEg94xk8=";
-      x86_64-linux = "sha256-gIN2NqyttMlkJnTyxnVjwza0injEhWA9HtvkMBhlESI=";
+      aarch64-linux = "sha256-J/y84X+Xht90eNvezqiM6nw/K1z1dxAWqUxg/NtYZOU=";
+      x86_64-linux = "sha256-gyATo7Mygq5Vlfrsy2YsyEOrDioB9wUzSOm/j7JGHII=";
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   mvnFetchExtraArgs.env = {
diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
index 45c51989133e..caaa48ad2a88 100644
--- a/pkgs/by-name/pr/protege/package.nix
+++ b/pkgs/by-name/pr/protege/package.nix
@@ -21,7 +21,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk11;
-  mvnHash = "sha256-/M8hWBDjtHkCetFB3ZuJrU23OOUsHi+MdqGRdwk4uRs=";
+  mvnHash = "sha256-hpMZzkZ0CmauOSXAt7Ie9E/9tpoJVEFC8wjAhAN3M/Y=";
 
   patches = [
     # Pin built-in Maven plugins to avoid checksum variations on Maven updates
diff --git a/pkgs/by-name/qu/quark-goldleaf/package.nix b/pkgs/by-name/qu/quark-goldleaf/package.nix
index 84edbf39ebde..81d9ed7df11e 100644
--- a/pkgs/by-name/qu/quark-goldleaf/package.nix
+++ b/pkgs/by-name/qu/quark-goldleaf/package.nix
@@ -33,7 +33,7 @@ maven.buildMavenPackage rec {
   ];
 
   mvnJdk = jdk';
-  mvnHash = "sha256-aozN9hAVBC805EIaU3IzNGJaR+oKkWshJdzutWODBT4=";
+  mvnHash = "sha256-78loFOt+uizt4jM6EEaJ0fvVnRPLjsMT0H7ZVs4SvSY=";
 
   # set fixed build timestamp for deterministic jar
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
index 3a7963fac305..9eb3008f3470 100644
--- a/pkgs/by-name/s3/s3proxy/package.nix
+++ b/pkgs/by-name/s3/s3proxy/package.nix
@@ -13,7 +13,7 @@ let
 in
 maven.buildMavenPackage {
   inherit pname version;
-  mvnHash = "sha256-hcfuLtYWEs1WFCpsM1q+axMlCgi04/McQl6nQBNkqyw=";
+  mvnHash = "sha256-4t2QXBrU74Zia435Ge9ncIvLef2TR72jDMk2oL4gwPY=";
 
   src = fetchFromGitHub {
     owner = "gaul";
diff --git a/pkgs/by-name/sc/scenebuilder/package.nix b/pkgs/by-name/sc/scenebuilder/package.nix
index 32a04715608e..d6c4a2bf4132 100644
--- a/pkgs/by-name/sc/scenebuilder/package.nix
+++ b/pkgs/by-name/sc/scenebuilder/package.nix
@@ -46,7 +46,7 @@ maven.buildMavenPackage rec {
     "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
   ];
 
-  mvnHash = "sha256-2UbjYbnMzVNplS+GPau+rzUMwc/X56esFkbs7GOosrw=";
+  mvnHash = "sha256-NPbD2nrGhP2MoV/EGbn8me9odIspFOpAce1OQHDySKE=";
 
   nativeBuildInputs = [
     copyDesktopItems
diff --git a/pkgs/by-name/sc/schemaspy/package.nix b/pkgs/by-name/sc/schemaspy/package.nix
index 092bbcd25827..278523e2627a 100644
--- a/pkgs/by-name/sc/schemaspy/package.nix
+++ b/pkgs/by-name/sc/schemaspy/package.nix
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnParameters = "-Dmaven.test.skip=true -Dmaven.buildNumber.skip=true";
-  mvnHash = "sha256-BDQj2Bhtksw98nHX59Ajfwba4c0KW6R0nLbRVUggrXQ=";
+  mvnHash = "sha256-zAuU/OjejzAErnWx57vM/WfsFsLcf0D8rDmA1A8PToE=";
 
   nativeBuildInputs = [
     makeWrapper
diff --git a/pkgs/by-name/se/secp256k1-jdk/package.nix b/pkgs/by-name/se/secp256k1-jdk/package.nix
index ea2800834b16..bfac43b07b8f 100644
--- a/pkgs/by-name/se/secp256k1-jdk/package.nix
+++ b/pkgs/by-name/se/secp256k1-jdk/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage (finalAttrs: {
   mvnOffline = false; # We need actions not allowed in Maven offline mode, but Nix sandboxing will still be enforced
   # make snapshot builds reproducible, disable Kotlin compiler daemon
   mvnParameters = "-Drevision=${finalAttrs.version} -Dkotlin.compiler.daemon=false";
-  mvnHash = "sha256-RedwILMEz1UKkzNugcUvlzRojV7Mdx0Wbf58hxxANpA=";
+  mvnHash = "sha256-Yo2OY/6wvtEcu0BbEd/CxKaNxYNo5MookVibzvFhMJg=";
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/sl/slipstream/package.nix b/pkgs/by-name/sl/slipstream/package.nix
index 0cc1bfe2c1fc..822c9cc1b80b 100644
--- a/pkgs/by-name/sl/slipstream/package.nix
+++ b/pkgs/by-name/sl/slipstream/package.nix
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk;
-  mvnHash = "sha256-JMbmteiSN2vTd+d9l0T47vl8MnHdAk8m08V1WFOGJfA=";
+  mvnHash = "sha256-0cte3otLksHyD2IpRmL+Buj4WMJ4OOTXPg6Qu4DDeyM=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
index aeca2c1ac844..9063c697143b 100644
--- a/pkgs/by-name/so/sonar-scanner-cli/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli/package.nix
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-sVaw5DbUI5EzNL5I4zWCHR7KFJIcbf6+6ca0cqIJDRk=";
   };
 
-  mvnHash = "sha256-Sz3v3i5nqZGtEPZAEv5GKq7iMu3QaYrGW+cipsQHvgA=";
+  mvnHash = "sha256-u1zzOsS7OmKTeKCTk4YjIWsfloxoZsD1xRDsqbVMPZE=";
 
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
index cd834722a6d6..3e8fc95fa3d4 100644
--- a/pkgs/by-name/so/sonarlint-ls/package.nix
+++ b/pkgs/by-name/so/sonarlint-ls/package.nix
@@ -25,7 +25,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk17;
-  mvnHash = "sha256-PUCdkIfnRPD4xF9bZ4irP3o5UHxSB7bDupuvf+bIciE=";
+  mvnHash = "sha256-5dBBm9o2bOFnl8gKQuPUV3+nh7qqF9EsCotEMPbqyM0=";
 
   # Disables failing tests which either need network access or are flaky.
   mvnParameters = lib.escapeShellArgs [
diff --git a/pkgs/by-name/sp/sportstracker/package.nix b/pkgs/by-name/sp/sportstracker/package.nix
index 196da2794f0a..8ed5512aa77c 100644
--- a/pkgs/by-name/sp/sportstracker/package.nix
+++ b/pkgs/by-name/sp/sportstracker/package.nix
@@ -39,7 +39,7 @@ maven.buildMavenPackage rec {
   ];
 
   mvnJdk = jdkWithJFX;
-  mvnHash = "sha256-Lm97XKv/AQuz9NSysgGJ5TpuLiFbx41oVdSgFy/YsgQ=";
+  mvnHash = "sha256-fSE8j++l5W5M32E8AbqA3q0sIR/RZEeHTeIgfKHlvxs=";
 
   mvnParameters = toString [
     "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z" # set fixed build timestamp for deterministic jar
diff --git a/pkgs/by-name/sq/sqlline/package.nix b/pkgs/by-name/sq/sqlline/package.nix
index fac4197b5093..977ea4f3d0ca 100644
--- a/pkgs/by-name/sq/sqlline/package.nix
+++ b/pkgs/by-name/sq/sqlline/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-rUlGtMgTfhciQVif0KaUcuY28wh+PrHsKen8qODom24=";
   };
 
-  mvnHash = "sha256-boC4KpeN5lxgbYUvt9CKVxPMCkpw6Ncmm784oCIzJds=";
+  mvnHash = "sha256-MP0eO/0bGeal+dN0Psdv6GJHE0ywCXPKWx/kip1mYtU=";
 
   nativeBuildInputs = [
     makeWrapper
diff --git a/pkgs/by-name/sw/swagger-codegen3/package.nix b/pkgs/by-name/sw/swagger-codegen3/package.nix
index 69b5f090e0ee..94abb4bb1a78 100644
--- a/pkgs/by-name/sw/swagger-codegen3/package.nix
+++ b/pkgs/by-name/sw/swagger-codegen3/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-5p8wVdPRsepwuXgl8weotxXrdGJcbe0Qv1VceCFrNdM=";
   };
 
-  mvnHash = "sha256-k5Qe+ZiWY1aWgtVBLtMcABk3mMSyy5JF2UORt7s8JaM=";
+  mvnHash = "sha256-3TRjm3Tv0QmwHv5TYPLAWw2zq0WWKnFaT4vVZbAiKI0=";
 
   mvnParameters = toString [
     "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
diff --git a/pkgs/by-name/ta/tabula-java/package.nix b/pkgs/by-name/ta/tabula-java/package.nix
index 735a59a43188..fb53abd951e3 100644
--- a/pkgs/by-name/ta/tabula-java/package.nix
+++ b/pkgs/by-name/ta/tabula-java/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-lg8/diyGhfkUU0w7PEOlxb1WNpJZVDDllxMMsTIU/Cw=";
   };
 
-  mvnHash = "sha256-/w/53Bzf1OIFN3m1OBBPOBu/7ETNnsZDQNC4pPmOMOo=";
+  mvnHash = "sha256-ejRQQ4nDDYZiL6RXMbFhqzHmL++JP37D77NZ1sulQzM=";
   mvnParameters = "compile assembly:single -Dmaven.test.skip=true";
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/ti/tika/package.nix b/pkgs/by-name/ti/tika/package.nix
index 0f440244ca74..ea4e132d2708 100644
--- a/pkgs/by-name/ti/tika/package.nix
+++ b/pkgs/by-name/ti/tika/package.nix
@@ -17,9 +17,9 @@
 
 let
   mvnDepsHashes = {
-    "x86_64-linux" = "sha256-ZlGOxVXU63AKzfWeOLGPa2l8v+Rv8Bzr4H/Er62cxk8=";
-    "aarch64-linux" = "sha256-CrOYBEnp8cVpdF2PrpGQjmdYH8ZKupm9Jf1LVyNoObk=";
-    "aarch64-darwin" = "sha256-zvvko6wSJoc2cgMLl7XVmypq0vVTirrIpJiEdypPlrU=";
+    "x86_64-linux" = "sha256-XA5/pHelU4nRxBWKdUTXiYy99xd/M9qOBAHeLR2htpI=";
+    "aarch64-linux" = "sha256-9/uwrlFgz1aKwzG+YLNF1P7b02T9M/lbpvr6DMr/+6Y=";
+    "aarch64-darwin" = "sha256-oUhrTbMRcZDnFiThoDG0uQa0yoURfxAry+yADkY43o8=";
   };
 
   knownMvnDepsHash =
diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index 5c7d172dae9c..2d0087046346 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -50,7 +50,7 @@ maven.buildMavenPackage rec {
   pname = "tinyMediaManager";
   version = "5.3.6";
 
-  mvnHash = "sha256-cVtZ5qMJ/9eaaIHWYNokwhhHBItzPwqhTdb5GhoSqqg=";
+  mvnHash = "sha256-wvuKUdFLX8SPib12BwtTMe+YSbfPzoF4NBjkaoHPfDk=";
 
   src = fetchFromGitLab {
     owner = "tinyMediaManager";
diff --git a/pkgs/by-name/tr/trimmomatic/package.nix b/pkgs/by-name/tr/trimmomatic/package.nix
index 35b4e29afbf7..ef4ce5dd702f 100644
--- a/pkgs/by-name/tr/trimmomatic/package.nix
+++ b/pkgs/by-name/tr/trimmomatic/package.nix
@@ -21,7 +21,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-rzJbW+v1aqhUbRCqtS1f3lvzKaL2pRdjuBNovrCRcJ8=";
   };
 
-  mvnHash = "sha256-GRH0bBxZd3ks3ccfUV+TcNZo3tkPeKFTY15I4dqBqow=";
+  mvnHash = "sha256-mthcHwWnZJ8hnhCfHGMdHcvJSct+JXHxTz6mlSaKTQw=";
   mvnJdk = jdk25;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 88bcac896f5a..43fa87e7a98b 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -93,7 +93,7 @@ maven.buildMavenPackage {
 
   mvnJdk = jdk;
 
-  mvnHash = "sha256-RGUxSR2pKhBBjHF7Num5KIK+anXg+v94L1Vqeuim9kU=";
+  mvnHash = "sha256-1krxRQ5+VWq2X7Bt6aDU6Phd3yGAYibCQbwQ2oarCaw=";
 
   mvnParameters = mvnParams;
   mvnDepsParameters = mvnParams;
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 0a0a10806554..6e4aecbce7ba 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -71,9 +71,9 @@ maven.buildMavenPackage rec {
 
   mvnHash = # OpenJFX artifacts are platform dependent
     if (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) then
-      "sha256-ZsEppL26eMoZr7DohbfrV57qRFDl+3UiTf4XyGLr3a4="
+      "sha256-PAEQoJ4e1mRoieydP79tTNy+rfVUn7McKJ24ikvXdWc="
     else
-      "sha256-mA2rBKDp3V3xfsrnAwJn5m7+h+2azu6SPczSsO75u4g=";
+      "sha256-5kstIM8lkm+JjPq8vZ29cWCT/GHcAEQQFWt/63xylRc=";
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 60ae475a0d7d..2abfe6eb7548 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -37,7 +37,7 @@ maven.buildMavenPackage rec {
 
   patches = [ ./stable-maven-plugins.patch ];
 
-  mvnHash = "sha256-Go5+7AtLkGkrympN6jNkc8zQcktyBhRNaOZpHOSBsgE=";
+  mvnHash = "sha256-Sb0pZ2uWwWoK0n7wisQ+P74aXbSpRyMoTAX8I1KusTQ=";
 
   strictDeps = true;
 
diff --git a/pkgs/by-name/zx/zxing/package.nix b/pkgs/by-name/zx/zxing/package.nix
index 24144aa0294e..58f14314fecd 100644
--- a/pkgs/by-name/zx/zxing/package.nix
+++ b/pkgs/by-name/zx/zxing/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-D+ZKfDa406RIaTRhH9yXxgP8EpGe0iQU9CqkOMC4UdE=";
   };
 
-  mvnHash = "sha256-n5Q/EbWlKsKwDkCDrZPlHB8QVWECSPClxevhsZBjNDU=";
+  mvnHash = "sha256-CGwI2edVdDwGTOBNcKowG0hSjmhRaHLVhYKCPrW1Fhs=";
 
   sourceRoot = "${finalAttrs.src.name}/javase";
 
