From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pytun: disable tests
Date: Sun, 11 Dec 2016 15:38:49 +0000
Message-ID: <21074.patch.54ce9f0b7c1b@nixpkgs.nixlore.dev>
In-Reply-To: <21074@nixpkgs.nixlore.dev>
References: <21074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21074/commits/54ce9f0b7c1beaac26a8a2fed80a31162498ba23
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e516a05b79ea..7a8a9cc1cfde 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9126,6 +9126,8 @@ in {
       sha256 = "1bxk0z0v8m0b01xg94f039j3bsclkshb7girvjqfzk5whbd2nryh";
     };
 
+    doCheck = false;
+
     meta = {
       homepage = https://github.com/montag451/pytun;
       description = "Linux TUN/TAP wrapper for Python";
