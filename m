From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ngrok-2: Use stable channel
Date: Tue, 12 Mar 2019 19:42:51 +0000
Message-ID: <57536.patch.859c28dae1bf@nixpkgs.nixlore.dev>
In-Reply-To: <57536@nixpkgs.nixlore.dev>
References: <57536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57536/commits/859c28dae1bf87eaa95aff94b3100942983b9da8
X-GitHub-Login: roberth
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
 
