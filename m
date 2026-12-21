From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] teyjus: do not redundantly set strictDeps
Date: Mon, 21 Dec 2026 14:41:51 +0000
Message-ID: <605566.patch.49fa3585a7cd@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/49fa3585a7cdf0370e64cc3e659fce837f8660ef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144151.CrAobFklF1bvhfD3xC0ckpop_aWBIHAUg8walN8nmTE@z>

---
 pkgs/by-name/te/teyjus/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/te/teyjus/package.nix b/pkgs/by-name/te/teyjus/package.nix
index cd9b6a863cbc..4282b1e17af4 100644
--- a/pkgs/by-name/te/teyjus/package.nix
+++ b/pkgs/by-name/te/teyjus/package.nix
@@ -22,8 +22,6 @@ in
     hash = "sha256-N4XKDd0NFr501PYUdb7PM2sWh0uD1/SUFXoMr10f064=";
   };
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     flex
     bison
