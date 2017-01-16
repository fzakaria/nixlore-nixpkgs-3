From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] ngrok-2: Use stable channel
Date: Mon, 16 Jan 2017 15:42:20 +0000
Message-ID: <21930.patch.8c1f21875376@nixpkgs.nixlore.dev>
In-Reply-To: <21930@nixpkgs.nixlore.dev>
References: <21930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21930/commits/8c1f218753761cc04635ac96ac5258079197422c
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ngrok-2/update | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ngrok-2/update b/pkgs/tools/networking/ngrok-2/update
index f5d7779a87ce..62b0c7e545e9 100755
--- a/pkgs/tools/networking/ngrok-2/update
+++ b/pkgs/tools/networking/ngrok-2/update
@@ -16,9 +16,10 @@ get_download_info() {
          channel=stable \
          os=$1 \
          goarm= \
-         target_version=2.2.8 \
          arch=$2
 
+#         target_version=2.2.8 \
+
     echo "}"
 }
 
