From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] remove nixpkgs-version.json, we do not need it
Date: Sat, 14 Jul 2018 01:23:18 +0000
Message-ID: <43507.patch.d44454fbf784@nixpkgs.nixlore.dev>
In-Reply-To: <43507@nixpkgs.nixlore.dev>
References: <43507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43507/commits/d44454fbf7844fe45ed88cb729b5340d76336756
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/bazel/nixpkgs-version.json | 7 -------
 1 file changed, 7 deletions(-)
 delete mode 100644 pkgs/test/bazel/nixpkgs-version.json

diff --git a/pkgs/test/bazel/nixpkgs-version.json b/pkgs/test/bazel/nixpkgs-version.json
deleted file mode 100644
index 3552603857d1..000000000000
--- a/pkgs/test/bazel/nixpkgs-version.json
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  "url": "https://github.com/nixos/nixpkgs-channels.git",
-  "rev": "2a8a5533d18b22ed983a1fe526ec16b801cbcd97",
-  "date": "2018-07-08T17:34:15+02:00",
-  "sha256": "1lxhr6gbr1slv5db12s729f6880sgsmmrw82japmsihfl24rqak4",
-  "fetchSubmodules": false
-}
