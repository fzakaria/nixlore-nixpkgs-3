From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/83] salut-a-toi: pin to wxPython30_gtk2
Date: Thu, 12 Apr 2018 15:56:11 +0000
Message-ID: <38858.patch.e6316b2956d9@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/e6316b2956d9c594bd15a749871464e0cc209735
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/salut-a-toi/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix b/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix
index 9ff1799ddd2d..85c9f6a657f3 100644
--- a/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix
+++ b/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix
@@ -20,7 +20,7 @@ in
 
     buildInputs = with python27Packages;
     [
-      python twisted urwid wxPython pygobject2
+      python twisted urwid wxPython30_gtk2 pygobject2
       dbus-python wrapPython setuptools file
       pycrypto pyxdg
     ] ++  (with requirements; [
