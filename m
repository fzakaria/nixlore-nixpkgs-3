From: "Henrik Jonsson" <me@hkjn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.trezor_agent: add hkjn to maintainers
Date: Fri, 20 Sep 2019 12:25:24 +0000
Message-ID: <69153.patch.11ddb02e7ecf@nixpkgs.nixlore.dev>
In-Reply-To: <69153@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153/commits/11ddb02e7ecf4e54e39296d689f8f3e7085621ca
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trezor_agent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trezor_agent/default.nix b/pkgs/development/python-modules/trezor_agent/default.nix
index ea941f0e7cab..ad4a30d97c50 100644
--- a/pkgs/development/python-modules/trezor_agent/default.nix
+++ b/pkgs/development/python-modules/trezor_agent/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec{
     description = "Using Trezor as hardware SSH agent";
     homepage = "https://github.com/romanz/trezor-agent";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ np mmahut ];
+    maintainers = with maintainers; [ hkjn np mmahut ];
   };
 
 }
