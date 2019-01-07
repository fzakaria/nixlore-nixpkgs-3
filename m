From: "ft" <git@f-t.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_x11: 410.78 -> 410.93
Date: Mon, 07 Jan 2019 01:30:13 +0000
Message-ID: <53531.patch.0ddbbd1d73ed@nixpkgs.nixlore.dev>
In-Reply-To: <53531@nixpkgs.nixlore.dev>
References: <53531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53531/commits/0ddbbd1d73ed59754bcb91befb53124842bb67c7
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 90efb9bda52f..0963b058a204 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -19,10 +19,10 @@ rec {
   stable = if stdenv.hostPlatform.system != "x86_64-linux"
     then legacy_390
     else generic {
-      version = "410.78";
-      sha256_64bit = "1ciabnmvh95gsfiaakq158x2yws3m9zxvnxws3p32lz9riblpdjx";
-      settingsSha256 = "1677g7rcjbcs5fja1s4p0syhhz46g9x2qqzyn3wwwrjsj7rwaz77";
-      persistencedSha256 = "01kvd3zp056i4n8vazj7gx1xw0h4yjdlpazmspnsmwg24ijb82x4";
+      version = "410.93";
+      sha256_64bit = "0q913rr0j24h50a17isi1j0amg8fl3xa15rrz3lq1ijxw8mybgik";
+      settingsSha256 = "0xg0rrapa8wj46jkwflcgv04ib789bj00d48chr3sy65djrciskn";
+      persistencedSha256 = "138w8xbmw64frdg3ncyq36qa43dyfq1hrccd3qp2zvklcr8cdy2v";
     };
 
   # No active beta right now
