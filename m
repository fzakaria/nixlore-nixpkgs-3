From: "Parnell Springmeyer" <parnell@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/78] Need to create a new build to see why it's failing
Date: Fri, 01 Jul 2016 19:36:01 +0000
Message-ID: <16654.patch.1f9494b75208@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654/commits/1f9494b752082ec3ac048e56d1c6364a2e23a675
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/shadow.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 3910831fb0e0..f6f66924f32b 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -102,6 +102,7 @@ in
         chgpasswd = { rootOK = true; };
       };
 
+
     security.permissionsWrappers.setuid = 
     [
       { program = "su";
