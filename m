From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] Update alternative_installation_guide.md
Date: Tue, 31 Dec 2019 13:06:11 +0000
Message-ID: <76734.patch.f7230546f0c8@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/f7230546f0c8feb4e0453a0878eda11e1925bd17
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 alternative_installation_guide.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/alternative_installation_guide.md b/alternative_installation_guide.md
index 27d282c6a828..da9b4fc04fab 100644
--- a/alternative_installation_guide.md
+++ b/alternative_installation_guide.md
@@ -8,7 +8,9 @@ Dont forget to unmount before:
 2. Started installation on Lenovo t420s. `wpa_supplicant.conf` was not available, also the 
 option in `/etc/nixos/configuration.nix` to uncomment `networking.wireless.enable = true;` was not
 available. So
+
 2.1. connect with `nmcli dev wifi connect "SSID" password "password"`  or
+
 2.2. use ethernet cable and configure the wifi later.
 In my case i decided to go with 2.2.
 
