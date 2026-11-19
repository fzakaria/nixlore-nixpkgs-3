From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add assembledev
Date: Thu, 19 Nov 2026 16:18:55 +0000
Message-ID: <590512.patch.976f036a67c0@nixpkgs.nixlore.dev>
In-Reply-To: <590512@nixpkgs.nixlore.dev>
References: <590512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590512/commits/976f036a67c0eafa28496c45f82cae9b5cf2075f
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1b5f60b91d2a..3f93de04aac9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2842,6 +2842,11 @@
     name = "AsPulse / あすぱる";
     keys = [ { fingerprint = "C919 E69E A7C0 E147 9E0F  C26E 1EDA D0C6 70BD 062D"; } ];
   };
+  assembledev = {
+    name = "assembledev";
+    github = "assembledev";
+    githubId = 299203145;
+  };
   assistant = {
     email = "assistant.moetron@gmail.com";
     github = "Assistant";
