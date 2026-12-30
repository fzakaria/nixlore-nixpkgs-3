From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloodhound-ce: 9.9.0 -> 9.11.2
Date: Wed, 30 Dec 2026 09:57:31 +0000
Message-ID: <609373.patch.2c5de04c8d31@nixpkgs.nixlore.dev>
In-Reply-To: <609373@nixpkgs.nixlore.dev>
References: <609373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609373/commits/2c5de04c8d31875fc4210abbcadaada523b39973
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/bloodhound-ce/missing-hashes.json      | 19 ++++++++++++++
 pkgs/by-name/bl/bloodhound-ce/package.nix     | 26 +++++++++----------
 2 files changed, 32 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bl/bloodhound-ce/missing-hashes.json b/pkgs/by-name/bl/bloodhound-ce/missing-hashes.json
index f788dcfcf509..b169b4950e6e 100644
--- a/pkgs/by-name/bl/bloodhound-ce/missing-hashes.json
+++ b/pkgs/by-name/bl/bloodhound-ce/missing-hashes.json
@@ -51,6 +51,25 @@
   "@esbuild/win32-ia32@npm:0.28.2": "462cfb1e452a5ec70b74713758557f504ed62ad2b4318eae690e9c59c02f57dc25dcafee7784b67f9c38c03f52d7db827176a2caa3a7ea94cd5f2023f7540b94",
   "@esbuild/win32-x64@npm:0.25.12": "bbdc69d57d85a6b8af85731c0979186aba54eb34c8d1de5eab4aa1d8fd45e3b38b5426c287cedf43228bb0794a741d9b2c55284c7db7d79335bc33dc389e7bb3",
   "@esbuild/win32-x64@npm:0.28.2": "c97fb5efdc1f3b861338115db13576bc7135b76528a8e554604ada34d5016eebad951cce7db96620b17c39d55ac29d64211aba25a043c36202379dbc8e41f704",
+  "@oxlint/binding-android-arm-eabi@npm:1.89.0": "c5f210fa3f9765af60b7af314cd802954aa15678e346595e781389e1936a21ede67edc56e432c386988007ae59cfc86ca395514dd5a73f35b9f29fd8789cdec1",
+  "@oxlint/binding-android-arm64@npm:1.89.0": "52faef1f29f78d66ef15b0397908d39ddae21e12c11e3238a0dc29dd396f0d6bb73227e27f4d70f1540d1ac7104e44186a20198ed0d846b1bdd11b3d5723edf2",
+  "@oxlint/binding-darwin-arm64@npm:1.89.0": "8d704716b456dcd10ed6978b2438fe115d60ed5ea672ddbf4528692c5318ce58e65ca4334ed73984d63e483a9d702960bc9bc275d7a28fb79dea6974c20de9a1",
+  "@oxlint/binding-darwin-x64@npm:1.89.0": "4c6153f0bf5195a0fb5b71ee8a264e0ff623ee762a022562d7094a0a72ca0f60090f578be25ceba6cce0bfcd11130ef138a3be4e79c3bd87ca9b49d1b7b03fd2",
+  "@oxlint/binding-freebsd-x64@npm:1.89.0": "8c148da29bb1ce943bfea42f591967ee5d77ab7d6c16eaa508eb3ad7b0f402db5d66ab70037fce0891431f15ccf53a9eedb668cdf324ea7dc4001fb4c5f65464",
+  "@oxlint/binding-linux-arm-gnueabihf@npm:1.89.0": "50dbcdcd23a3dd421ae2737f3c87104b34eaf4e22f866a2971bab0b1a5b3a4b33aa2cc73a1e2fcf0664c5f954bb08c5547673eb1adc7f8c1bb628055ac5373ec",
+  "@oxlint/binding-linux-arm-musleabihf@npm:1.89.0": "a5901fe46482df82c94b026f3fd462bdde80c41b2a640c4c9c4b5d4298fb2b3ee556b315dc23a366360ec2680405a32f55ad5d1212de2f0f7fffe43d64ebbb42",
+  "@oxlint/binding-linux-arm64-gnu@npm:1.89.0": "692b4ae9f215e54a8e93b0080f236b52f0b16816b1d0299c5e8176ef34bfb6111cd2f48ca71cd76d44d5419bf363c36dae463b0886bcd286ea015519492b9ed3",
+  "@oxlint/binding-linux-arm64-musl@npm:1.89.0": "e15116af138ab9fad51c4a2a101104185afbdc302f084403700fa8876220cd520c3fa313522c4b5470fd9019671c6fa97aabaeaa66f4d662c28bf8fa998c8e8b",
+  "@oxlint/binding-linux-ppc64-gnu@npm:1.89.0": "c46c7cb1eee1dc34d0044306dbe595fa5c28e880d04b7e8ced14e2d242225c1bfca1893010f7368627c20a2a90dfb12fb908fcd4409d3ab16e5c2e49a293c3cb",
+  "@oxlint/binding-linux-riscv64-gnu@npm:1.89.0": "2665b851cbfe7089499df0640113b1afbc2365d6272c5124061f25c6d279de5e814b42c47da2eaaa0d8b0600b669d06bbd1d2f96d508bbfb423cb1bf92f8a29a",
+  "@oxlint/binding-linux-riscv64-musl@npm:1.89.0": "d259007e5556d69e5cb1fe580f998c3dfe4c4659d13ab3dfdc2b1a204f49efb0514198034cd12ff2eaf6a019b60dd8bd25211d48f4a5ac3a258447af4d52753f",
+  "@oxlint/binding-linux-s390x-gnu@npm:1.89.0": "a794de53c46e499ebda67a23a2b17dd7f614a3c524c8ee8786a0385d556af809cf965d979585a4343de82ebf7d0af2c78282f602ce96a152cab970056410d97d",
+  "@oxlint/binding-linux-x64-gnu@npm:1.89.0": "b3392bd676ac52237df1b6f964277e9b71fff125f5a5725dce412c6ebd3873b42831e394f81b142fdd1880289ef9f322e4b3fed5cbb17205c791cf4eb9eb2431",
+  "@oxlint/binding-linux-x64-musl@npm:1.89.0": "3dbbb22d3102fca328c1d94c25c3b25c2fa3fa6bfaeaa92c63209914769b6e10e9111294ab457a3c823875db03c8a2e0b3b6db30510f7bbe1a64cfdfdc698724",
+  "@oxlint/binding-openharmony-arm64@npm:1.89.0": "42163110df73c3e4aeaa756f3a45fa5524e9466a7a42efb2b5ccfed39257a73524fe2e4002aeef844bc0377d63a485d1651a3e1cd599e899c110b9c6f59a6564",
+  "@oxlint/binding-win32-arm64-msvc@npm:1.89.0": "ba2ef6583cb79704a1638a6779358b805bbdbf29e9c0309df47a60db78442b611d9776e68fb9ad0811e852802e953fd485b3ecc3279d71c4d3699710397b094f",
+  "@oxlint/binding-win32-ia32-msvc@npm:1.89.0": "a65033321c847d3b044b45a40d60460d5fab670ab14cebf7413951f8217df7a14dca501716fb7982a43365f0292bb8ecfddd49fccc53b1145af318874888175d",
+  "@oxlint/binding-win32-x64-msvc@npm:1.89.0": "95be11dc62e43c18d3d6df723934f880f25d110d1273cb4b5b8516dc22c7cd60ed8740f40a9e4d87efee78aac1beb8cc24f644f31ebdcc05675155f23b62a38d",
   "@rollup/rollup-android-arm-eabi@npm:4.60.1": "02e0a1742b32eacea5bd3f074145a0563d3ff7a8983d55e48453f71e23d4824869ad4a8c5a45a75e3bddbcb666177644f6ab7cea820d72702648e165bf4024e3",
   "@rollup/rollup-android-arm64@npm:4.60.1": "088feba3a68b3fdf9b8f6bc25b93b6373fa705fc2a8650e2a8767cd14dfb0f38725d3b90cd784bb034d041fb704fdfeed94a0cdc711b74ad8fdf0f4ccbd1e208",
   "@rollup/rollup-darwin-arm64@npm:4.60.1": "a69de43444a8313b4ed3550f2f6a756cca02baa37c0d4a6cecbe0ac1c50b76d7cd441c8ebc90c88c057f37830597082546261c86967e49fa3ed613767f54aa56",
diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
index 48d767842a5e..46ee6634e3ea 100644
--- a/pkgs/by-name/bl/bloodhound-ce/package.nix
+++ b/pkgs/by-name/bl/bloodhound-ce/package.nix
@@ -24,13 +24,13 @@ let
   # reference: https://github.com/SpecterOps/BloodHound/blob/main/dockerfiles/bloodhound.Dockerfile
 
   pname = "bloodhound-ce";
-  version = "9.9.0";
+  version = "9.11.2";
 
   src = fetchFromGitHub {
     owner = "SpecterOps";
     repo = "BloodHound";
     tag = "v${version}";
-    hash = "sha256-SP8KnnL5VhZLM+Uow1DofAt8tqulFB0OoH9VWFs0/K0=";
+    hash = "sha256-76O/eokeDGz9TwDXdFmscYbR9xOLQOOxAOL+BLuKQdQ=";
 
     postFetch = ''
       cd $out
@@ -65,7 +65,7 @@ let
 
     offlineCache = yarn-berry.fetchYarnBerryDeps {
       inherit (finalAttrs) missingHashes src;
-      hash = "sha256-FSydgrjBrgRVO0XnlAwv5G0kzxiRUsFNvenQ3k/c42I=";
+      hash = "sha256-W2Nwvcg6VIo0MQyyEnUdYGbHdITnAsd2FJl262L17Mg=";
     };
 
     prePatch = ''
@@ -89,16 +89,16 @@ let
     '';
   });
 
-  azurehoundVersion = "3.1.3";
-  sharphoundVersion = "2.17.1";
+  azurehoundVersion = "3.1.6";
+  sharphoundVersion = "2.18.0";
 
   azurehoundHashes = {
-    darwin_amd64 = "sha256-O2Lzta29cZOA6lbUKIyEQm8jRNqFwd0iShqYrmiauZ4=";
-    darwin_arm64 = "sha256-PedhEv5X8PKw3tXVjrIlOmGlj1T2fkkFCW+a+stQ4kc=";
-    linux_amd64 = "sha256-uBQRaphQZY7za+VMP44tFWCgVgyjdwUiBt76wGTlpo0=";
-    linux_arm64 = "sha256-5Btf42b8R+Tp+z0EVBd4Q/bZL86la0AK8KJW6bzFWvo=";
-    windows_amd64 = "sha256-1sVDq+C3NkDSuDn9G9MN1V88D+qDcL7wYgCpBzyxZvw=";
-    windows_arm64 = "sha256-TWk8ciZU8H7gfbUS8jvf/5S5DWS5VOWNXnltQt3CBSk=";
+    darwin_amd64 = "sha256-ZYX8ENX/lmHscMRMmnKv2b6FevzE4fbrjQu3ShNeBck=";
+    darwin_arm64 = "sha256-bV888hcr7/Q4nimQA0///5oMka3D3lyljz9Ma0ZqGbE=";
+    linux_amd64 = "sha256-QqN0WHlHqu7oJ1Ole4lAu6NCiGu7GCu5MMWzP4lgoDc=";
+    linux_arm64 = "sha256-nA2aYw/0cAJl11opErLKz7Q4MFs9K/Lv1wfO2VUbFn0=";
+    windows_amd64 = "sha256-F/Gp10LHscUDglnyN8FuIZocfuBJxKjMdO7zXgjyHTk=";
+    windows_arm64 = "sha256-/lpXSlgL+TPaRGiaU1n0Jri/v/HFAfNJewKSeZKtLXU=";
   };
 
   azurehoundSources = mapAttrs' (name: hash: {
@@ -111,7 +111,7 @@ let
 
   sharphoundSource = fetchurl {
     url = "https://github.com/SpecterOps/SharpHound/releases/download/v${sharphoundVersion}/sharphound_v${sharphoundVersion}_windows_x86.zip";
-    hash = "sha256-Y41tQI+HBnpmSzge/BHa5ddry/tFFFJFMUX5Y8cJsko=";
+    hash = "sha256-4jOHCe6dSxHBeull3+wSGpeSfEUQsKMvekjlsKCCwWk=";
   };
 
   collectors = pipe azurehoundSources [
@@ -157,7 +157,7 @@ buildGo127Module {
     "cmd/api/src/cmd/bhapi"
   ];
 
-  vendorHash = "sha256-HY5bQ4+SXJ4KBvn6rEWZYFHZcO8dk2DS7yi+TtLUnv8=";
+  vendorHash = "sha256-jqOngFWdUXCwnLd4wGTx4qjh6Thd1L6Kg3DEiROK/OY=";
 
   overrideModAttrs = {
     preBuild = ""; # go modules shouldn't depend on frontend
