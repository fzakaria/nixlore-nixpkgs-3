From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nghttpx: fix building manual
Date: Wed, 15 Nov 2017 02:45:42 +0000
Message-ID: <31680.patch.011b4609d908@nixpkgs.nixlore.dev>
In-Reply-To: <31680@nixpkgs.nixlore.dev>
References: <31680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31680/commits/011b4609d908ad61d0acc22ceee80f3b5c7c4b96
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nghttpx/nghttpx-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
index 121daf2fc1fe..cce65be321a8 100644
--- a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
+++ b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
@@ -132,7 +132,7 @@
       type        = lib.types.int;
       default     = 0;
       description = ''
-        Set maximum number of open files (RLIMIT_NOFILE) to <N>. If 0
+        Set maximum number of open files (RLIMIT_NOFILE) to &lt;N&gt;. If 0
         is given, nghttpx does not set the limit.
 
         Please see https://nghttp2.org/documentation/nghttpx.1.html#cmdoption-nghttpx--rlimit-nofile
