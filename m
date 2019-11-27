From: "Simon Weber" <sweber2342@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-frontend: 20190919.0 -> 20191002.2
Date: Wed, 27 Nov 2019 20:09:03 +0000
Message-ID: <74360.patch.76b1bc90dbe3@nixpkgs.nixlore.dev>
In-Reply-To: <74360@nixpkgs.nixlore.dev>
References: <74360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74360/commits/76b1bc90dbe368e5e05a22e3d4437f68e31ef153
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index fd873011488a..4cf9f123f6d6 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -4,11 +4,11 @@ buildPythonPackage rec {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20190919.0";
+  version = "20191002.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1xdw8fj4njc3sf15mlyiwigrwf89xsz4r2dsv6zs5fnl512r439a";
+    sha256 = "1d2n60dm7wikk986a140lhwmg1ahi2f6bvf1hvz9kaniq6ff40gw";
   };
 
   # no Python tests implemented
