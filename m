From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ISSUE_TEMPLATE: replace technical details withh nix-info
Date: Tue, 14 Nov 2017 01:46:28 +0000
Message-ID: <31643.patch.cec203be165c@nixpkgs.nixlore.dev>
In-Reply-To: <31643@nixpkgs.nixlore.dev>
References: <31643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31643/commits/cec203be165cdec630d327015ab4f0e9f18b3195
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE.md | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE.md b/.github/ISSUE_TEMPLATE.md
index 756a2a30f0cc..466d8d2c359e 100644
--- a/.github/ISSUE_TEMPLATE.md
+++ b/.github/ISSUE_TEMPLATE.md
@@ -8,7 +8,5 @@
 
 ## Technical details
 
-* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
-* Nix version: (run `nix-env --version`)
-* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
-* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
+Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
+results.
