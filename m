From: "Leif Metcalf" <me@leif.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update git clone command example
Date: Wed, 25 Mar 2020 06:57:03 +0000
Message-ID: <83341.patch.c3f8e598ed45@nixpkgs.nixlore.dev>
In-Reply-To: <83341@nixpkgs.nixlore.dev>
References: <83341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83341/commits/c3f8e598ed457688bac68516f2ccf9894e5236ed
X-GitHub-Login: leifmetcalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 944c17a137e7..54ba8e4786d5 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -369,7 +369,7 @@ automatically select the right version of GHC and other build tools to build,
 test and execute apps in an existing project downloaded from somewhere on the
 Internet. Pass the `--nix` flag to any `stack` command to do so, e.g.
 ```shell
-git clone --recursive https://github.com/yesodweb/wai
+git clone --recurse-submodules https://github.com/yesodweb/wai.git
 cd wai
 stack --nix build
 ```
