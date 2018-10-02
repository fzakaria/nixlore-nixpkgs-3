From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pkgs.nixosTest: format
Date: Tue, 02 Oct 2018 20:45:00 +0000
Message-ID: <47684.patch.d82e1528f866@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684/commits/d82e1528f866b27fadee020e101458cd6a14d5c4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a86c8ba5169..d25b0807e9cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22247,7 +22247,7 @@ with pkgs;
   /*
    * Run a NixOS VM network test.
    *
-   * This is equivalent to  import ./make-test.nix  from the NixOS manual
+   * This is equivalent to `import ./make-test.nix` from the NixOS manual
    * For details see https://nixos.org/nixos/manual/index.html#sec-nixos-tests
    *
    * Parameter:
