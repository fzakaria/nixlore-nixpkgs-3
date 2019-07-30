From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: Add myself to CODEOWNERS for ranger
Date: Tue, 30 Jul 2019 14:03:11 +0000
Message-ID: <65604.patch.b91cfbb2466c@nixpkgs.nixlore.dev>
In-Reply-To: <65604@nixpkgs.nixlore.dev>
References: <65604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65604/commits/b91cfbb2466c14e75a1ff7b3b7563d33c67cc315
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm one of the maintainers of the ranger package but I'm not a NixOS
maintainer so I don't get notified when PRs affect the package. This
makes it hard to "maintain" anything. I always figured this would be a
misuse of CODEOWNERS but multiple NixOS maintainers have told me, "Well,
that's what CODEOWNERS is for." So this is my way of committing to
maintaining the nixpkgs expression for ranger.
---
 .github/CODEOWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 51cca15632d7..8943d764e4df 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -139,3 +139,6 @@
 
 # Bazel
 /pkgs/development/tools/build-managers/bazel @mboes @Profpatsch
+
+# Ranger
+/pkgs/applications/misc/ranger @toonn
