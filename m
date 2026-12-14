From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.blackfire: 2026.11.4 -> 2026.12.2
Date: Mon, 14 Dec 2026 14:22:22 +0000
Message-ID: <602341.patch.eef2d3f8072c@nixpkgs.nixlore.dev>
In-Reply-To: <602341@nixpkgs.nixlore.dev>
References: <602341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602341/commits/eef2d3f8072cf1cee80ce4262223856926fce5f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c29965a7c424838c51a0afd4e1602da1f080f259)
---
 pkgs/by-name/bl/blackfire/php-probe.nix | 50 ++++++++++++-------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/bl/blackfire/php-probe.nix b/pkgs/by-name/bl/blackfire/php-probe.nix
index 75068bdd61fa..e3415e70f31d 100644
--- a/pkgs/by-name/bl/blackfire/php-probe.nix
+++ b/pkgs/by-name/bl/blackfire/php-probe.nix
@@ -16,51 +16,51 @@ let
   phpMajor = lib.versions.majorMinor php.version;
   inherit (stdenv.hostPlatform) system;
 
-  version = "2026.11.4";
+  version = "2026.12.2";
 
   hashes = {
     "x86_64-linux" = {
       system = "amd64";
       hash = {
-        "8.1" = "sha256-8h63B7okwmlBpBO+S72Lto6FOFTY/z5pJ1UDlpHPQ5w=";
-        "8.2" = "sha256-zCW1FeCjdmMH/X+oJ4imUmD942jLihuVDiV2qEaPBeI=";
-        "8.3" = "sha256-bDJAfNn+54ZksPlJ2rMdBkRBvjN8x2+Jht04y6L7GuI=";
-        "8.4" = "sha256-/Npijwm0551PnuFCPZ/e7IcsXZelqHYq0E7SE6HLZF8=";
-        "8.5" = "sha256-7HQie3dBFBQf4T4nltlZVt5207Fh473osJETXr51IUM=";
-        "8.6" = "sha256-JDYFaLIccELcmf+YpjF2Hxn/ZbZgLP++3ux5lCwn2y4=";
+        "8.1" = "sha256-qxbjOvC995gypnYhqi2Yn+dvuSYUSyvF2M0pRasuJCU=";
+        "8.2" = "sha256-6wXDoK6KQq8N0bIjAXoiHsb0kxFZNPQzBEZBr3NIB3s=";
+        "8.3" = "sha256-WGbUOKTBh9ciJ/B0b6oq7k7PopkKXIpvGaZOwDdEDxM=";
+        "8.4" = "sha256-osVoeV/n5UVLIvbqlnLmn4+2MEo6uUftGEB+6DejSQs=";
+        "8.5" = "sha256-1DDOEa0A7AVdmbpdPr6WZXfShrXKTHJbcPRCv07KbOs=";
+        "8.6" = "sha256-y7Dob7ppaxwBE/URcRWZF6vWXMnn7UA0yMIL+nujRKk=";
       };
     };
     "i686-linux" = {
       system = "i386";
       hash = {
-        "8.1" = "sha256-WVM9Cth5XE0oP3DMvBtmfQMtQusoRiDP7Umhil2aHVA=";
-        "8.2" = "sha256-U9dl7uyW9dv16pTbPKv/tilusstzqR4GCAKy5Jm3e1I=";
-        "8.3" = "sha256-+rP5jYvKoX+D1zfVqDLiK1DScgpiztVYHkyIJEkdELs=";
-        "8.4" = "sha256-GnrTf9eTfRMlo5EyUcrbfUSsxxwsEJ1assmFA3LteA4=";
-        "8.5" = "sha256-e/xvHNEhdmJATGfuv8RYl6COZRlh+nN9kUJ+LuPHXIM=";
-        "8.6" = "sha256-6wgtT1pC0GXNGLS9ehYpMDgo4Whorr0JZeyEnCQcB1E=";
+        "8.1" = "sha256-/RLxzsV91Np75aa0aoHrY0HbARIU8p4mycSSBMqXPeY=";
+        "8.2" = "sha256-3egD0LJ3i5nQRSzk9BwaICyhyyoXQJkEQq3Q1Yl/1uQ=";
+        "8.3" = "sha256-0994PaVuK41iStDPDnp/Po0N0KpUQFM3jo/qN/uuBvY=";
+        "8.4" = "sha256-gLFDvd+gTPnedyeWRpyqz3Bf4mrWQIESi54dygyZAXw=";
+        "8.5" = "sha256-ufO9czrg8jVyOh5gzGLNHKcheK5AE8z2V+yQIUF2JEQ=";
+        "8.6" = "sha256-AYEVs1A5KVEUSOW5ZQZYc9wga6QMYtapMvYABJtWwNA=";
       };
     };
     "aarch64-linux" = {
       system = "arm64";
       hash = {
-        "8.1" = "sha256-zFUcTGk0FnAibOywZPmGxEcNz89uGqaaWUwjD5QjenA=";
-        "8.2" = "sha256-z9sPeZ9E0uoYT+BYZIqQ19BsHx3qfHsVNwDHzJ8pUoI=";
-        "8.3" = "sha256-XX28qtvfWESf3EcpFLn7I4tkYEQCdaD/vH1kIzKCKqg=";
-        "8.4" = "sha256-0WCjPFpq9tIc5W1NkSoSXz44dojohuJKbJUy1hri4I8=";
-        "8.5" = "sha256-lwJyhI2AJjBwlwd+BVvxTBN+jSgIMjqPm/E4y0KB7Ww=";
-        "8.6" = "sha256-IPrfMOWwFLp6t6qb4vZ4+LF1KZaKSuSQHK+Iu79p8Bg=";
+        "8.1" = "sha256-cl//SCInPQZFihKD/W7LvPE4YJ3B+MvD67GO9ZriSTw=";
+        "8.2" = "sha256-fyu2YCCUdA7e1x1F4P44GTNKAbzDcWzkYsMa2cELepg=";
+        "8.3" = "sha256-z06Jz2ldeG9MnqKu6d6gaFjj9QfpLLs7JZA2/WO8CCM=";
+        "8.4" = "sha256-caYnNGK40CODHHIhseoVMKp9hxDslnSuYx5BT2N8r+w=";
+        "8.5" = "sha256-1iRwZBFtaVg8Y1SzgfnClOTd27I6GXIE2jIrqx1c2FM=";
+        "8.6" = "sha256-7F7y4B8VHifMxpiSISpNgDuUS+nMFXWxaFxTbhU3x6g=";
       };
     };
     "aarch64-darwin" = {
       system = "arm64";
       hash = {
-        "8.1" = "sha256-3L85esURQDAegLTWMPpTJioXJiKk5hejUQysCEqH/60=";
-        "8.2" = "sha256-k1vcKQiDrnkzNYF6lzndl0LwUuko/4Al/JyJbwjUNIQ=";
-        "8.3" = "sha256-F7fDJyWtmpw3X1+bM9VG4O5OHn9/FENMHlzwxic9hSk=";
-        "8.4" = "sha256-igmtgzCl30wI9QN/mbUE+wL2hBA1uu6wToc6vkVTX+E=";
-        "8.5" = "sha256-+QjeIXnX2svpR7mihDrp2pet1idws7HHh7S7wUgZ9to=";
-        "8.6" = "sha256-laijHu4s3lV1DH9QVJckBC1wJoJbmXxIzDnlpNAu3Xg=";
+        "8.1" = "sha256-tG+jS+LVv/GqxeQfDfkJcDah8gh2y+iLH4yQIQubQ/8=";
+        "8.2" = "sha256-h8LlfOigZn3g4MLylc3OIC3yfq4NER14F66qKKQnRGc=";
+        "8.3" = "sha256-S5M5BDKu9X0SnwcHwJWq9iz6JlHEziw9xQiGIJYlGNk=";
+        "8.4" = "sha256-LydeAFISGDgrnjFJmaQ/Wm3T7kKOSBPmaEev9PXMSQ4=";
+        "8.5" = "sha256-MSrJ6AVmD4/1xngfZShc23f1kWwanwbp4KA5LmSzL5A=";
+        "8.6" = "sha256-F8q/bpOXuC13uUXC6d8CMNBFrAnVgJ+CLIer1OHR7EA=";
       };
     };
   };
