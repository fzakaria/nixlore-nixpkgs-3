From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thin-provisioning-tools: 0.8.2 -> 0.8.5
Date: Tue, 04 Jun 2019 20:41:12 +0000
Message-ID: <62700.patch.3b5c4dbcc10c@nixpkgs.nixlore.dev>
In-Reply-To: <62700@nixpkgs.nixlore.dev>
References: <62700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62700/commits/3b5c4dbcc10c1c924047029d86915f566e994a2a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/thin-provisioning-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/thin-provisioning-tools/default.nix b/pkgs/tools/misc/thin-provisioning-tools/default.nix
index c538ee40dfa8..5102d919d352 100644
--- a/pkgs/tools/misc/thin-provisioning-tools/default.nix
+++ b/pkgs/tools/misc/thin-provisioning-tools/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "thin-provisioning-tools";
-  version = "0.8.2";
+  version = "0.8.5";
 
   src = fetchFromGitHub {
     owner = "jthornber";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0m0vngy619mm6bzmkd4n363yab9lvxan2wsbx1y7g0vaf5s33nhr";
+    sha256 = "0fxmzjbnsb2xjawp9mkix398r0aiqzwdsbmyvxd7fdf4cyvqriis";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
