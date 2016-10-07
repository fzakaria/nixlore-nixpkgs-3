From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] pythonPackages.searx: bump requests dependency
Date: Fri, 07 Oct 2016 08:54:22 +0000
Message-ID: <19319.patch.13196ed478f5@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/13196ed478f5cddc80a5a603850cfadeac4e90bf
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59159febe889..64b3335c003a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26988,7 +26988,7 @@ in modules // {
     postPatch = ''
       substituteInPlace requirements.txt \
         --replace 'pyopenssl==0.15.1' 'pyopenssl==16.0.0' \
-        --replace 'requests==2.10.0' 'requests==2.11.0' \
+        --replace 'requests==2.10.0' 'requests==2.11.1' \
         --replace 'python-dateutil==2.5.3' 'python-dateutil==2.4.2' \
         --replace 'flask==0.11.1' 'flask==0.10.1' \
         --replace 'ndg-httpsclient==0.4.1' 'ndg-httpsclient==0.4.0' \
