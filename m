From: "nicolonic" <50383746+nicolonic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add nicolonic
Date: Mon, 14 Dec 2026 22:49:14 +0000
Message-ID: <602533.patch.844788a76679@nixpkgs.nixlore.dev>
In-Reply-To: <602533@nixpkgs.nixlore.dev>
References: <602533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602533/commits/844788a76679fd7833b5dcc339ab41b4534b721f
X-GitHub-Login: nicolonic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 86de3fc8b7d8..e9750b7d6ff0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21646,6 +21646,11 @@
     githubId = 11260285;
     keys = [ { fingerprint = "22B2 237B 0158 EE61 704C E191 7684 D229 0313 47AA"; } ];
   };
+  nicolonic = {
+    github = "nicolonic";
+    githubId = 50383746;
+    name = "Nicholas Nicolo";
+  };
   nicomem = {
     email = "nix@nicomem.com";
     github = "nicomem";
