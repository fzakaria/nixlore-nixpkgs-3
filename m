From: "Tom Bereknyei" <tom@dds.mil>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gateone: fix url
Date: Wed, 17 Jan 2018 05:19:53 +0000
Message-ID: <33966.patch.fab59ab8b123@nixpkgs.nixlore.dev>
In-Reply-To: <33966@nixpkgs.nixlore.dev>
References: <33966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33966/commits/fab59ab8b12325902fded9598cbbe4798aa20fd7
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1dc82363ca73..7b5d6fbcbeb2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4828,7 +4828,7 @@ in {
     };
     propagatedBuildInputs = with self; [tornado futures html5lib pkgs.openssl pkgs.cacert pkgs.openssh];
     meta = {
-      homepage = https://liftoffsoftware.com/;
+      homepage = https://liftoffsoftware.com/Products/GateOne;
       description = "GateOne is a web-based terminal emulator and SSH client";
       maintainers = with maintainers; [ tomberek ];
 
