From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] update metasploit hash in gemset.nix
Date: Mon, 21 Jan 2019 06:11:27 +0000
Message-ID: <54405.patch.9022ad75b77c@nixpkgs.nixlore.dev>
In-Reply-To: <54405@nixpkgs.nixlore.dev>
References: <54405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54405/commits/9022ad75b77c65fdee6b3d531750736c070d926e
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/metasploit/gemset.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/metasploit/gemset.nix b/pkgs/tools/security/metasploit/gemset.nix
index 193db274cb22..f1e17dd64b33 100644
--- a/pkgs/tools/security/metasploit/gemset.nix
+++ b/pkgs/tools/security/metasploit/gemset.nix
@@ -325,7 +325,7 @@
     source = {
       fetchSubmodules = false;
       rev = "bf949b7fd2a705a74ca02f66792f80ab41b4c81a";
-      sha256 = "0p5mfrlbl62vi0yf4a4kc0q4nq5ag9kz94jwa1lqqcb1rw7474gk";
+      sha256 = "0shlc8yq8kfpwa6mk9ns87irl72hgfkgs1qhm34vyak3x99jxc5a";
       type = "git";
       url = "https://github.com/rapid7/metasploit-framework";
     };
@@ -966,4 +966,4 @@
     };
     version = "0.3.0";
   };
-}
\ No newline at end of file
+}
