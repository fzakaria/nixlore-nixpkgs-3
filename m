From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] COPYING: there are no more bootstrap binaries in Nixpkgs tree
Date: Wed, 08 Nov 2017 07:55:26 +0000
Message-ID: <31386.patch.9633d912b5b4@nixpkgs.nixlore.dev>
In-Reply-To: <31386@nixpkgs.nixlore.dev>
References: <31386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31386/commits/9633d912b5b4a003c791a951daae06f04de0f96a
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 COPYING | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/COPYING b/COPYING
index a632d6f58b12..afc460fff5cb 100644
--- a/COPYING
+++ b/COPYING
@@ -23,9 +23,7 @@ WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
 
 Note: the license above does not apply to the packages built by the
 Nix Packages collection, merely to the package descriptions (i.e., Nix
-expressions, build scripts, etc.).  Also, the license does not apply
-to some of the binaries used for bootstrapping Nixpkgs (e.g.,
-pkgs/stdenv/linux/tools/bash).  It also might not apply to patches
+expressions, build scripts, etc.).  It also might not apply to patches
 included in Nixpkgs, which may be derivative works of the packages to
 which they apply.  The aforementioned artifacts are all covered by the
 licenses of the respective packages.
