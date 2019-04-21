From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove prometheus-statsd-bridge alias
Date: Sun, 21 Apr 2019 20:28:48 +0000
Message-ID: <59983.patch.cf2d0ed49aab@nixpkgs.nixlore.dev>
In-Reply-To: <59983@nixpkgs.nixlore.dev>
References: <59983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59983/commits/cf2d0ed49aab544cece0a8ff6a7491b3b67ab028
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The executable name and arguments are different in prometheus-statsd-exporter.
---
 pkgs/top-level/aliases.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1b6b362d975c..ada0de74be71 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -253,7 +253,6 @@ mapAliases ({
   postgis = postgresqlPackages.postgis;
   # end
   procps-ng = procps; # added 2018-06-08
-  prometheus-statsd-bridge = prometheus-statsd-exporter;  # added 2017-08-27
   pulseaudioLight = pulseaudio; # added 2018-04-25
   qca-qt5 = libsForQt5.qca-qt5;  # added 2015-12-19
   qt_gstreamer = qt-gstreamer;  # added 2017-02
