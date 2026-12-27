From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tensorflow: 2.22.0 -> 2.22.1
Date: Sun, 27 Dec 2026 00:45:51 +0000
Message-ID: <607834.patch.615da771571c@nixpkgs.nixlore.dev>
In-Reply-To: <607834@nixpkgs.nixlore.dev>
References: <607834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607834/commits/615da771571cb6b59faefcaf2e527bb108447505
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227004551.s1iRb2owdzETLyaK_1SNbSCYdjOX82f4zMlrV72B_0o@z>

Diff: https://github.com/tensorflow/tensorflow/compare/v2.22.0...v2.22.1
Changelog: https://github.com/tensorflow/tensorflow/releases/tag/v2.22.1
Assisted-by: OpenCode (mistral-5-flash)
---
 .../tensorflow/binary-hashes.nix              | 98 +++++++++----------
 .../python-modules/tensorflow/prefetcher.sh   |  2 +-
 2 files changed, 50 insertions(+), 50 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/binary-hashes.nix b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
index 47bc168e3efb..198d1a38abfb 100644
--- a/pkgs/development/python-modules/tensorflow/binary-hashes.nix
+++ b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
@@ -1,104 +1,104 @@
 {
-  version = "2.22.0";
+  version = "2.22.1";
   version_jetson = "2.16.1+nv24.08";
   x86_64-linux_310 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp310-cp310-manylinux_2_27_x86_64.whl";
-    hash = "sha256-MfIRQKKTyUJbYk7Vm0cnQeYdjbS8zWuCS+oK2iGcD/g=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cpu-2.22.1-cp310-cp310-manylinux_2_27_x86_64.whl";
+    hash = "sha256-ZnT6X/mmybHV8XGwuz/8ygyHz/QsyQllgbCGSWReWog=";
   };
   x86_64-linux_311 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp311-cp311-manylinux_2_27_x86_64.whl";
-    hash = "sha256-hlDzD314NEyNAWndPz4n3JGJcMJ/dP5rc8cd1U/j1z4=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cpu-2.22.1-cp311-cp311-manylinux_2_27_x86_64.whl";
+    hash = "sha256-T6Z06ZZgs+DYdVYPNAcA2YSiMQvt/Wx8HwJelYZpWIw=";
   };
   x86_64-linux_312 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp312-cp312-manylinux_2_27_x86_64.whl";
-    hash = "sha256-Nk+y+zsic/lIloXsxDNyBo84gzn7vhWmY3945gslMzQ=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cpu-2.22.1-cp312-cp312-manylinux_2_27_x86_64.whl";
+    hash = "sha256-+42JM+kER2qW07nA6f1010oeFB2FMVYl1J4eDNlF0D4=";
   };
   x86_64-linux_313 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp313-cp313-manylinux_2_27_x86_64.whl";
-    hash = "sha256-ZU3CeAnsDC5Aw+kykZsnPKgeT3ZOKY51zN99OR3ytns=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cpu-2.22.1-cp313-cp313-manylinux_2_27_x86_64.whl";
+    hash = "sha256-Nf6Ck2AIVNdHrz56lFjUSzrt99R4PQQGNgYbqTuG4Ko=";
   };
   x86_64-linux_314 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp314-cp314-manylinux_2_27_x86_64.whl";
-    hash = "sha256-pseZhxX7Km2PCKVjb5KWEKYtSKGSQoYFc2omONBtIo0=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cpu-2.22.1-cp314-cp314-manylinux_2_27_x86_64.whl";
+    hash = "sha256-6WWK6kL8uzH53EGfJ840e+6SYRBPg03Sayi2T9eVHiU=";
   };
   x86_64-linux_310_cuda12 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp310-cp310-manylinux_2_27_x86_64.whl";
-    hash = "sha256-QCwlivyu82Cz+9ZYBXo2thcmRoxmPbcmNim432ALZNM=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp310-cp310-manylinux_2_27_x86_64.whl";
+    hash = "sha256-8g0l8qCaGFGRka76+lVL1F5TkPV8/hx9TLX/zX0CDoc=";
   };
   x86_64-linux_311_cuda12 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp311-cp311-manylinux_2_27_x86_64.whl";
-    hash = "sha256-hGqGBSV+yS+5USmHFek8Vt71wJjq7beamwZW9EjEwWM=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp311-cp311-manylinux_2_27_x86_64.whl";
+    hash = "sha256-n8wCfwKcSzGb55Nn8OJhvY7luePlhXsVxzUv8lkN4ug=";
   };
   x86_64-linux_312_cuda12 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp312-cp312-manylinux_2_27_x86_64.whl";
-    hash = "sha256-8n/gzEQTHIiUOrWaGz+TOcC+fJuDuFQLVHOHyJAMfa4=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp312-cp312-manylinux_2_27_x86_64.whl";
+    hash = "sha256-tHmM0mqT9KE6mytcZVm0L94+x7YMYKE9blI+eNk3Vv0=";
   };
   x86_64-linux_313_cuda12 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp313-cp313-manylinux_2_27_x86_64.whl";
-    hash = "sha256-v885Sh4/V7sH54vBztQQ5rbjEH6ITTXKcv8xx8CEdK0=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp313-cp313-manylinux_2_27_x86_64.whl";
+    hash = "sha256-6elHwoJ9+dXj8CXfZw9uOhxleGaxkR2jjExZHdVJhE8=";
   };
   x86_64-linux_314_cuda12 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp314-cp314-manylinux_2_27_x86_64.whl";
-    hash = "sha256-TqS7xQTWwQGLXDn/mlukDI8wja7sbg1Tar5v8huHRSU=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp314-cp314-manylinux_2_27_x86_64.whl";
+    hash = "sha256-IoKToardWFMylj41n/DIR0gvrqhJCuUnsEhIXtz8Wgk=";
   };
   x86_64-linux_311_cuda13 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cuda13-2.22.0-cp311-cp311-manylinux_2_27_x86_64.whl";
-    hash = "sha256-VMWhZkgSyx7xvGv4BXZXoUsREWiylXkk8ZNLD91JnWo=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cuda13-2.22.1-cp311-cp311-manylinux_2_27_x86_64.whl";
+    hash = "sha256-XrAyEbaLajS0qHd9bacMqawvuOQ4AE0jJHBR79Ghq8M=";
   };
   x86_64-linux_312_cuda13 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cuda13-2.22.0-cp312-cp312-manylinux_2_27_x86_64.whl";
-    hash = "sha256-L3OGMtOTXGSOLEbaNBYclPRPJLZSZLOnfBwnvJdhEh8=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cuda13-2.22.1-cp312-cp312-manylinux_2_27_x86_64.whl";
+    hash = "sha256-b90J+wSnqD3szRAKcKiuyVPe8hHZ+F+wu6h8parKOQ4=";
   };
   x86_64-linux_313_cuda13 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cuda13-2.22.0-cp313-cp313-manylinux_2_27_x86_64.whl";
-    hash = "sha256-I9nG7ZbqkGzSPQmVYbBevR7hvwdscWmI6y7826kuI1w=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cuda13-2.22.1-cp313-cp313-manylinux_2_27_x86_64.whl";
+    hash = "sha256-Cfo29YXnbcVk+BeU0jP++60ZmgGd5ynlmq4Y8HoTdOk=";
   };
   x86_64-linux_314_cuda13 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cuda13-2.22.0-cp314-cp314-manylinux_2_27_x86_64.whl";
-    hash = "sha256-MPqXQIkmXujeZEmpuXTOFg5Qx6fflvA4trVem0OU7QA=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow_cuda13-2.22.1-cp314-cp314-manylinux_2_27_x86_64.whl";
+    hash = "sha256-/LZbwuQxvQeOikTWPeDPn9rtwtlJXO9qCJKGMPaVXqQ=";
   };
   aarch64-linux_310 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp310-cp310-manylinux_2_27_aarch64.whl";
-    hash = "sha256-pMokNHALskOTPwzL4UnNlFr7FwyLrwg2CGBDKaLs22s=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp310-cp310-manylinux_2_27_aarch64.whl";
+    hash = "sha256-BINsc0XKyDKEJFLzwcO0T9sohgkKzLI04FmW3DfaKEs=";
   };
   aarch64-linux_311 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp311-cp311-manylinux_2_27_aarch64.whl";
-    hash = "sha256-WCptznL53BtvnpdezJUkRTWtQwqkJLQ1X46XLY2dJO0=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp311-cp311-manylinux_2_27_aarch64.whl";
+    hash = "sha256-YP7RAfCTC4p1HkmSL/INlzXC33DAhwIEzl4pvKOtcsk=";
   };
   aarch64-linux_312 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp312-cp312-manylinux_2_27_aarch64.whl";
-    hash = "sha256-moahdfPcHP+PVQqGH+QPrk6ywWHMMA56+yNkM7yDjkg=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp312-cp312-manylinux_2_27_aarch64.whl";
+    hash = "sha256-GPP3WLhs9K+46zYbYvZjXeYrGvYwj5iMuw0XV8QrcOg=";
   };
   aarch64-linux_313 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp313-cp313-manylinux_2_27_aarch64.whl";
-    hash = "sha256-K1GWlmn0TEjRZFCWl1hnFRVrsd2DdD0SGubEL3prl6s=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp313-cp313-manylinux_2_27_aarch64.whl";
+    hash = "sha256-UN1YSsMS5VGFq+cSYbP73Dm5bZ/3NbG1IhRb6jrO4I4=";
   };
   aarch64-linux_314 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp314-cp314-manylinux_2_27_aarch64.whl";
-    hash = "sha256-4PbUBSpVUJz4BIX/MGLCoiNLSSenW60ClEYZgR8oypQ=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp314-cp314-manylinux_2_27_aarch64.whl";
+    hash = "sha256-mAWyJrts20slgLcunn+8Qp+OBuQHJRTtUxcKskbsyGc=";
   };
   aarch64-linux_310_jetson = {
     url = "https://developer.download.nvidia.com/compute/redist/jp/v61/tensorflow/tensorflow-2.16.1+nv24.08-cp310-cp310-linux_aarch64.whl";
     hash = "sha256-7jzTPCT3XsnUKVgEma6ce/3LSoM7TpLos7EJJln7KHw=";
   };
   aarch64-darwin_310 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp310-cp310-macosx_12_0_arm64.whl";
-    hash = "sha256-RlA63V9f0T8A0h3h6AWQ8Kqo4nARBmgJQW1R5XXTik4=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp310-cp310-macosx_12_0_arm64.whl";
+    hash = "sha256-ZJ1YrVUxcY9GebP/Q+ddQSq1vQVTzPUXokhM9pgyFMY=";
   };
   aarch64-darwin_311 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp311-cp311-macosx_12_0_arm64.whl";
-    hash = "sha256-tbV2l0kDEPj8F4qMhtbVUi66XxQbp+4Zihs5gDZb5RY=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp311-cp311-macosx_12_0_arm64.whl";
+    hash = "sha256-GSS1yP48O/KoWQ9yoaRd/uuYjzPFppeGRx5gc+i7/qo=";
   };
   aarch64-darwin_312 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp312-cp312-macosx_12_0_arm64.whl";
-    hash = "sha256-q21/CX2jRke0Gr3LSuTN+VrgLUQOdPuHSVBGBriF+Eg=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp312-cp312-macosx_12_0_arm64.whl";
+    hash = "sha256-LIrNyytPu9FDxhrT5H3NI8U0UUvw1Fw7EsZ5SnPj11U=";
   };
   aarch64-darwin_313 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp313-cp313-macosx_12_0_arm64.whl";
-    hash = "sha256-VQnON1IiDSIlsGpPVQyxejem0O/A4HxrpSe6M+jCz/w=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp313-cp313-macosx_12_0_arm64.whl";
+    hash = "sha256-UZCBjB1jCh26wilDXbaq3jlfKuXvhGDEA64k2QCony0=";
   };
   aarch64-darwin_314 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp314-cp314-macosx_12_0_arm64.whl";
-    hash = "sha256-5A27ELo6pOfkaEVNRtedhsXLVN93XnkIKiG778iqhJ0=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.1%22/tensorflow-2.22.1-cp314-cp314-macosx_12_0_arm64.whl";
+    hash = "sha256-zQivF/ARwVtolwArIkZEenW8otgnwvFhsYGDTYbnINA=";
   };
 }
diff --git a/pkgs/development/python-modules/tensorflow/prefetcher.sh b/pkgs/development/python-modules/tensorflow/prefetcher.sh
index a6d69618c7dc..7ab7ffe61cb7 100755
--- a/pkgs/development/python-modules/tensorflow/prefetcher.sh
+++ b/pkgs/development/python-modules/tensorflow/prefetcher.sh
@@ -1,6 +1,6 @@
 #!/usr/bin/env bash
 
-version="2.22.0"
+version="2.22.1"
 version_jetson="2.16.1+nv24.08"
 
 bucket="https://storage.googleapis.com/tensorflow/versions/%22${version}%22"
