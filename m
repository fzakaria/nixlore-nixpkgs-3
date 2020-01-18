From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] dotnet-sdk_2: add alias
Date: Sat, 18 Jan 2020 02:12:25 +0000
Message-ID: <77961.patch.64e92b596ca4@nixpkgs.nixlore.dev>
In-Reply-To: <77961@nixpkgs.nixlore.dev>
References: <77961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77961/commits/64e92b596ca494bbb12101c8f0e0cf239548de42
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da21b43919a0..18747547b9f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -217,6 +217,8 @@ in
 
   dotnet-sdk = dotnetCorePackages.sdk_2_1;
 
+  dotnet-sdk_2 = dotnetCorePackages.sdk_2_1;
+
   dotnet-netcore = dotnetCorePackages.netcore_2_1;
 
   dotnet-aspnetcore = dotnetCorePackages.aspnetcore_2_1;
