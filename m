From: "Ignat Loskutov" <ignat.loskutov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update PULL_REQUEST_TEMPLATE.md
Date: Fri, 04 Nov 2016 15:50:10 +0000
Message-ID: <20160.patch.d91eba4ec390@nixpkgs.nixlore.dev>
In-Reply-To: <20160@nixpkgs.nixlore.dev>
References: <20160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20160/commits/d91eba4ec39020f1a04fefa4bccda21953db760c
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the rebranding of OS X into macOS
---
 .github/PULL_REQUEST_TEMPLATE.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 981ed156b343..3482ae16e263 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -9,7 +9,7 @@
     on non-NixOS)
 - Built on platform(s)
    - [ ] NixOS
-   - [ ] OS X
+   - [ ] macOS
    - [ ] Linux
 - [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
 - [ ] Tested execution of all binary files (usually in `./result/bin/`)
