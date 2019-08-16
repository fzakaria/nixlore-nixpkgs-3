From: "Matt Smith" <matt@offtopica.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add 00-matt
Date: Fri, 16 Aug 2019 13:37:49 +0000
Message-ID: <66720.patch.0ce6eb4b5911@nixpkgs.nixlore.dev>
In-Reply-To: <66720@nixpkgs.nixlore.dev>
References: <66720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66720/commits/0ce6eb4b5911a16208657039e9d635fc1fad8db7
X-GitHub-Login: 00-matt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7f70963723db..60f7b2be5217 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -40,6 +40,12 @@
   See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
   */
 {
+  "00-matt" = {
+    name = "Matt Smith";
+    email = "matt@offtopica.uk";
+    github = "00-matt";
+    githubId = 48835712;
+  };
   "0x4A6F" = {
     email = "0x4A6F@shackspace.de";
     name = "Joachim Ernst";
