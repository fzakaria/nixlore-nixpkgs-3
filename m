From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: Whitelist two ABIs used on Arm
Date: Wed, 26 Apr 2017 02:02:09 +0000
Message-ID: <25227.patch.23cc0c4420d3@nixpkgs.nixlore.dev>
In-Reply-To: <25227@nixpkgs.nixlore.dev>
References: <25227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25227/commits/23cc0c4420d3b2d5fb023f2368ba7d11412c1fba
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index f6315b8ad2a9..26744322e9e4 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -89,6 +89,8 @@ rec {
     msvc = {};
     eabi = {};
     androideabi = {};
+    gnueabi = {};
+    gnueabihf = {};
     unknown = {};
   };
 
