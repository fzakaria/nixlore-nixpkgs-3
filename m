From: "Philip Patsch" <philip.patsch@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: add mboes and Profpatsch for bazel packaging
Date: Thu, 08 Nov 2018 10:48:03 +0000
Message-ID: <49901.patch.4b86f57a6562@nixpkgs.nixlore.dev>
In-Reply-To: <49901@nixpkgs.nixlore.dev>
References: <49901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49901/commits/4b86f57a6562d92b02477dadc8abc90bce412d23
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an elevated commercial interest of keeping the bazel
ecosystem up-to-date, Tweag I/O takes on maintainership.
---
 .github/CODEOWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 52604f62fdf7..80485eb1352a 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -123,3 +123,6 @@
 
 # Idris
 /pkgs/development/idris-modules @Infinisil
+
+# Bazel
+/pkgs/development/tools/build-managers/bazel @mboes @Profpatsch
