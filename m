From: "Piyush Raj" <hello@piyushraj.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cef-binary: 151.3.16 -> 158.0.7
Date: Fri, 01 Jan 2027 20:52:38 +0000
Message-ID: <610285.patch.880a410896d3@nixpkgs.nixlore.dev>
In-Reply-To: <610285@nixpkgs.nixlore.dev>
References: <610285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610285/commits/880a410896d34d7109aff4dd89e267d861fbb864
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101205238.37byHr4A-2BjCDtTUs7YxGF9bcAiiOXfs4KNdJcDr8g@z>

---
 pkgs/by-name/ce/cef-binary/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 0d8db5c3ffde..6efc6959c703 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -29,13 +29,13 @@
   libx11,
   libxshmfence,
   libxcb,
-  version ? "151.3.16",
-  gitRevision ? "be1e15d",
-  chromiumVersion ? "151.0.7922.109",
+  version ? "158.0.7",
+  gitRevision ? "8900448",
+  chromiumVersion ? "158.0.8127.108",
   buildType ? "Release",
   srcHashes ? {
-    aarch64-linux = "sha256-gRYcEylZAUvKTOmV1zw9TyiEkv6FZ0vhVT1mLwne57k=";
-    x86_64-linux = "sha256-6usxPmA53kZIVYk9KHxNXrTscSaXjqg8YWS/SiPcAXo=";
+    aarch64-linux = "sha256-25j/ziLcdtXK3Epco98LhhoXUV1ZfQURLHlmURNS5AU=";
+    x86_64-linux = "sha256-wwANHEBdCD7MhgeQihwhGh6gacIIoSneMtH99GI4EIU=";
   },
   withAngleLibs ? null,
 }:
