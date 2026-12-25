From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dart.flutter_webrtc: add 1.7.0 version
Date: Fri, 25 Dec 2026 23:00:50 +0000
Message-ID: <607431.patch.34e6c95a482f@nixpkgs.nixlore.dev>
In-Reply-To: <607431@nixpkgs.nixlore.dev>
References: <607431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607431/commits/34e6c95a482f558d26342d5f034c878a8f2a690b
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225230050.pkzzdZC2nMa9kawJ1gXmsB2Jfj0K2Oh9VDT1rsbbF5M@z>

---
 .../flutter_webrtc/libwebrtc-info.json                     | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/libwebrtc-info.json b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/libwebrtc-info.json
index 8e96bd007385..58df7a1719d7 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/libwebrtc-info.json
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/libwebrtc-info.json
@@ -12,5 +12,12 @@
       "linux-x64": "sha256-i7YWInDjoIjtuo7Y19m20zXJpIQCa4Ez4uFT/PtXDCY=",
       "linux-arm64": "sha256-BHy0RtxoTnnEtoLLFz16+kt1uddwochNlvz2n4FgumU="
     }
+  },
+  "1.7.0": {
+    "version": "m150.7871.09",
+    "hashes": {
+      "linux-x64": "sha256-yoY9l0Lu1TP4zYtoip6kT4+pEPWFi+rG0qejG56gzPE=",
+      "linux-arm64": "sha256-SOzazyMSGUzTsJCC9fIEmI/+3uv8ZHZ+chc97/EsQ/U="
+    }
   }
 }
