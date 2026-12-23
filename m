From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gittuf: 0.18.0 -> 0.19.0
Date: Wed, 23 Dec 2026 22:08:24 +0000
Message-ID: <606668.patch.46481d5a8686@nixpkgs.nixlore.dev>
In-Reply-To: <606668@nixpkgs.nixlore.dev>
References: <606668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606668/commits/46481d5a8686335f13e310d459247253e11f939d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b90dd9b49c0a807f54e73d0f48de979926954ed9)
---
 pkgs/by-name/gi/gittuf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
index 96035864d124..f76cb6cf2e69 100644
--- a/pkgs/by-name/gi/gittuf/package.nix
+++ b/pkgs/by-name/gi/gittuf/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gittuf";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "gittuf";
     repo = "gittuf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a7vcC6oNcdowM+9J4I66qkFjPktzbwCv3IbsO1Me/dM=";
+    hash = "sha256-oJQMGKi1tDF/UaTn+lyfkZHlm0X9anCIDzGjgdc4lGM=";
   };
 
-  vendorHash = "sha256-wydhdcmdrmo9Gezopt+gN1nPRGm/T2yPxjfLwcMGW14=";
+  vendorHash = "sha256-uSdUC+q9wPyQpLmx33ryZiEFa/DRQlmqibpazHQUGlo=";
 
   ldflags = [ "-X github.com/gittuf/gittuf/internal/version.gitVersion=${finalAttrs.version}" ];
 
