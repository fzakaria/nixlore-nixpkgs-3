From: "Ethan Pailes" <ethanpailes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tomb: init at 2.2
Date: Fri, 22 Apr 2016 13:15:07 +0000
Message-ID: <14895.patch.b09133be9fc3@nixpkgs.nixlore.dev>
In-Reply-To: <14895@nixpkgs.nixlore.dev>
References: <14895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14895/commits/b09133be9fc3dd3e7a948c414dca18f759fba1c1
X-GitHub-Login: ethanpailes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8a736420553..d0067f5aeb79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16618,4 +16618,6 @@ in
   discord = callPackage ../applications/networking/instant-messengers/discord { };
 
   golden-cheetah = qt5.callPackage ../applications/misc/golden-cheetah {};
+
+  tomb = callPackage ../os-specific/linux/tomb {};
 }
