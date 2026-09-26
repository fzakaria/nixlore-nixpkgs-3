From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: 3.50.3 -> 3.50.4
Date: Sat, 26 Sep 2026 02:06:15 +0000
Message-ID: <567033.patch.11d61eb729dc@nixpkgs.nixlore.dev>
In-Reply-To: <567033@nixpkgs.nixlore.dev>
References: <567033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567033/commits/11d61eb729dc4be657f337445679a6f65c205261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_50/data.json | 82 +++++++++----------
 1 file changed, 41 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_50/data.json b/pkgs/development/compilers/flutter/versions/3_50/data.json
index 42a82523526f..7d1e1b626aee 100644
--- a/pkgs/development/compilers/flutter/versions/3_50/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_50/data.json
@@ -1,54 +1,54 @@
 {
-  "version": "3.50.3",
-  "engineVersion": "95122026668d749d712dbdb069255e7385e5029f",
+  "version": "3.50.4",
+  "engineVersion": "9cd60c2018612c4602571f959abc20236181c996",
   "channel": "stable",
-  "dartVersion": "3.14.3",
+  "dartVersion": "3.14.4",
   "dartHash": {
-    "x86_64-linux": "sha256-ZI696WKqszQJnctfm7vOfFjnuJo0OuiygpDJcjv6vgI=",
-    "aarch64-linux": "sha256-1GF5dmj1RF0o7zHy1QCthRSY3e91oYDLPeyl56Lfbpo=",
-    "aarch64-darwin": "sha256-iC2yfl92qy96QN7jaIRUO9alomv4XTVTh/8lq3TueEQ="
+    "x86_64-linux": "sha256-GC9nSbHoxePde+++1THg75m2P2iAtMq6mfZxm1A9UHA=",
+    "aarch64-linux": "sha256-vky3z9zWkC5HDOlkreF0GUpvW73/bqtPw/4WM0MIjkA=",
+    "aarch64-darwin": "sha256-j5CtpK3SD9itzMxWVbafgDRCnegk9WYQ2dwSk/8yL1E="
   },
-  "flutterHash": "sha256-huNbCvb5md5oUAAaoI0b8a2hoRs4plkTNBdN1U5TqLc=",
+  "flutterHash": "sha256-eZiy72iDqFSBcJiEFHcUBytmeX9X2N0htAAPVB11iZY=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-eg0RIQyBLLhNcXcuvpo8z7yYYEbwUgi3TUnGTZqOjk4=",
-      "aarch64-linux": "sha256-OtZVsVdi7sFImwtUYD0Sk9htYA1a1lHbFEOl6Oz+3DI=",
-      "x86_64-linux": "sha256-OtZVsVdi7sFImwtUYD0Sk9htYA1a1lHbFEOl6Oz+3DI="
+      "aarch64-darwin": "sha256-iP+nC+1CjQ4nCrQipFPKFDceZ9/uyCRuulAcOdPFlBM=",
+      "aarch64-linux": "sha256-c8uUNJAgVjrB0TdMsOXsuhhoRzX8hC8xRjGS2FI/Nfc=",
+      "x86_64-linux": "sha256-c8uUNJAgVjrB0TdMsOXsuhhoRzX8hC8xRjGS2FI/Nfc="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-OPHidr3LBLiQvIqISqrLnBFNvBRD/5RChTIJ0Mlxmhg=",
-      "aarch64-linux": "sha256-OPHidr3LBLiQvIqISqrLnBFNvBRD/5RChTIJ0Mlxmhg=",
-      "x86_64-linux": "sha256-OPHidr3LBLiQvIqISqrLnBFNvBRD/5RChTIJ0Mlxmhg="
+      "aarch64-darwin": "sha256-Ke3/2Tr/WPL1cNbWwba+9PBtIVFBj30WA1JplEP/kBg=",
+      "aarch64-linux": "sha256-Ke3/2Tr/WPL1cNbWwba+9PBtIVFBj30WA1JplEP/kBg=",
+      "x86_64-linux": "sha256-Ke3/2Tr/WPL1cNbWwba+9PBtIVFBj30WA1JplEP/kBg="
     },
     "ios": {
-      "aarch64-darwin": "sha256-x228ki+46bc5EFsMGoDgHUFo/3nIjzW68ZRdxgFdDC8=",
-      "aarch64-linux": "sha256-x228ki+46bc5EFsMGoDgHUFo/3nIjzW68ZRdxgFdDC8=",
-      "x86_64-linux": "sha256-x228ki+46bc5EFsMGoDgHUFo/3nIjzW68ZRdxgFdDC8="
+      "aarch64-darwin": "sha256-QbjxEdu+ziHrXDHxSycSOY9gQyQB5C++OzmuBBFij8M=",
+      "aarch64-linux": "sha256-QbjxEdu+ziHrXDHxSycSOY9gQyQB5C++OzmuBBFij8M=",
+      "x86_64-linux": "sha256-QbjxEdu+ziHrXDHxSycSOY9gQyQB5C++OzmuBBFij8M="
     },
     "linux": {
-      "aarch64-darwin": "sha256-jIo7pCrbs7VnAfpU+PBOaAchom9jx6WY2+d8chj2wBo=",
-      "aarch64-linux": "sha256-jIo7pCrbs7VnAfpU+PBOaAchom9jx6WY2+d8chj2wBo=",
-      "x86_64-linux": "sha256-ORO0m6ZcvrtGwJ9MhaO8RxBsX7oyzLYzsy1dkoBnJDs="
+      "aarch64-darwin": "sha256-08rkxN+hX58P5qLL8+G+4kk8z9J/hHfP6SsRzi/GyVI=",
+      "aarch64-linux": "sha256-08rkxN+hX58P5qLL8+G+4kk8z9J/hHfP6SsRzi/GyVI=",
+      "x86_64-linux": "sha256-6W6cEy5l7B7duJqZxPiR3K2Ud83TURgUIOA3vH2U8G8="
     },
     "macos": {
-      "aarch64-darwin": "sha256-b0ktewWUjSP5i46q3KdYdpg7fcG+8tiv6+GHA+j17SA=",
-      "aarch64-linux": "sha256-b0ktewWUjSP5i46q3KdYdpg7fcG+8tiv6+GHA+j17SA=",
-      "x86_64-linux": "sha256-b0ktewWUjSP5i46q3KdYdpg7fcG+8tiv6+GHA+j17SA="
+      "aarch64-darwin": "sha256-6wi+8izR1WRUcdEybEb+jpB6XikOlZTkxezS1cVN6JU=",
+      "aarch64-linux": "sha256-6wi+8izR1WRUcdEybEb+jpB6XikOlZTkxezS1cVN6JU=",
+      "x86_64-linux": "sha256-6wi+8izR1WRUcdEybEb+jpB6XikOlZTkxezS1cVN6JU="
     },
     "universal": {
-      "aarch64-darwin": "sha256-9X3KyWXHzk9E/Q7ce87XbXTYVzClhMo2p+dZkb7FWNY=",
-      "aarch64-linux": "sha256-E9nafkX5/gb4+zsggwAGy+6TBWvI4ag2nc7j6JN3dhA=",
-      "x86_64-linux": "sha256-f79SK698EMWRWiWZ9Kc2x/8akqGroFIeRuTBJqT78yk="
+      "aarch64-darwin": "sha256-J04M0TXKH8ug+PAjhXTpf/IZ7l/+vYt2HAuuReYMaTI=",
+      "aarch64-linux": "sha256-hDueRiSsfsIYyJmI45Js7K0cGQ7QtGZye1+uhshixvA=",
+      "x86_64-linux": "sha256-P63vcpBgftiR7pLE/zrBt6/lCeR7VAB3QQWr0axNNF0="
     },
     "web": {
-      "aarch64-darwin": "sha256-5wbn08DdQ3HbbZvG/vewGehCAdnkbHMbjLcfRfYN/zk=",
-      "aarch64-linux": "sha256-5wbn08DdQ3HbbZvG/vewGehCAdnkbHMbjLcfRfYN/zk=",
-      "x86_64-linux": "sha256-5wbn08DdQ3HbbZvG/vewGehCAdnkbHMbjLcfRfYN/zk="
+      "aarch64-darwin": "sha256-vfzlB/R5XtcmzC3ix2tAEuvKlea3QVzXhWvTiQ0wE+0=",
+      "aarch64-linux": "sha256-vfzlB/R5XtcmzC3ix2tAEuvKlea3QVzXhWvTiQ0wE+0=",
+      "x86_64-linux": "sha256-vfzlB/R5XtcmzC3ix2tAEuvKlea3QVzXhWvTiQ0wE+0="
     },
     "windows": {
-      "aarch64-darwin": "sha256-3vyqGimBB8riAm/628g6i9UjqMSTx6R+dgWPYbPFHsg=",
-      "aarch64-linux": "sha256-3vyqGimBB8riAm/628g6i9UjqMSTx6R+dgWPYbPFHsg=",
-      "x86_64-linux": "sha256-yLJUtjocOIH5iI88KMKorWit7nbno1Oy0T5RPmML2Uo="
+      "aarch64-darwin": "sha256-86fwUhTKZrIG2yaUVNmUUk7png+GdbPHGQoz/dIwlvA=",
+      "aarch64-linux": "sha256-86fwUhTKZrIG2yaUVNmUUk7png+GdbPHGQoz/dIwlvA=",
+      "x86_64-linux": "sha256-LHRAwtz2uC12hR5AYaNW+nG5OTscVC02l4kb77VNUWc="
     }
   },
   "pubspecLock": {
@@ -307,11 +307,11 @@
         "dependency": "direct main",
         "description": {
           "name": "dds",
-          "sha256": "f8e875dcd7b5e5073a7bfe54095144c70487f18e2f8e47fa51c09dd67eccfb0c",
+          "sha256": "0e2bc0a9f304b0531ba8ddc65ff16da9e833cd42e03d97a7b13d79ebc3f1a716",
           "url": "https://pub.dev"
         },
         "source": "hosted",
-        "version": "5.4.0"
+        "version": "6.0.0"
       },
       "dds_service_extensions": {
         "dependency": "direct main",
@@ -327,11 +327,11 @@
         "dependency": "direct main",
         "description": {
           "name": "devtools_shared",
-          "sha256": "13df2c17d5f21dd7c92d08145386d45e1153364c04e531e994afb0ee7b67554b",
+          "sha256": "9278d5fa946a0fb8fa5cbf938c71827d05fd8ef856db3c77fb06f689a7bf0369",
           "url": "https://pub.dev"
         },
         "source": "hosted",
-        "version": "13.1.0"
+        "version": "15.0.0"
       },
       "dtd": {
         "dependency": "direct main",
@@ -347,11 +347,11 @@
         "dependency": "direct main",
         "description": {
           "name": "dwds",
-          "sha256": "6d7b931386a211398f6173ab2d29a8c45d48b1c54fa050a47b901d04ec1aacb8",
+          "sha256": "65db71042fc618745d17adb197325537db5e935905bb68382a310f699276820d",
           "url": "https://pub.dev"
         },
         "source": "hosted",
-        "version": "27.2.1"
+        "version": "28.0.0"
       },
       "extension_discovery": {
         "dependency": "direct main",
@@ -817,11 +817,11 @@
         "dependency": "direct main",
         "description": {
           "name": "sse",
-          "sha256": "a9a804dbde8bfd369da3b4aa241d44d63a6486a97388c54ec166073d88c52302",
+          "sha256": "3f5651aa788a13011ad96220566fa8ca73e5075909b571f740ffe3f8b2bb0132",
           "url": "https://pub.dev"
         },
         "source": "hosted",
-        "version": "4.2.0"
+        "version": "5.0.0"
       },
       "stack_trace": {
         "dependency": "direct main",
@@ -927,11 +927,11 @@
         "dependency": "direct main",
         "description": {
           "name": "unified_analytics",
-          "sha256": "28bb11ef24567e720dc1397cba60df03cc5aded5bf6bef4d17b49934402c719b",
+          "sha256": "4013958a461aafcd9b80baf96b85e1537ae10991a05e7b05f34e4bee6202dfb0",
           "url": "https://pub.dev"
         },
         "source": "hosted",
-        "version": "8.0.18"
+        "version": "8.4.0"
       },
       "uuid": {
         "dependency": "direct main",
