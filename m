From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:08 +0000
Message-ID: <47856.patch.69ae262a02d2@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/69ae262a02d28670486eba3ebc3e82122a40d5a7
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/lightdm/run-dir.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/lightdm/run-dir.patch b/pkgs/applications/display-managers/lightdm/run-dir.patch
index eb8e5a0f4d7e..d62691f0608d 100644
--- a/pkgs/applications/display-managers/lightdm/run-dir.patch
+++ b/pkgs/applications/display-managers/lightdm/run-dir.patch
@@ -6,7 +6,7 @@ index 16b80f7..b3af435 100644
  #guest-account-script=guest-account
  #logind-check-graphical=false
  #log-directory=/var/log/lightdm
--#run-directory=/var/run/lightdm
+-#run-directory=/run/lightdm
 +run-directory=/run/lightdm
  #cache-directory=/var/cache/lightdm
  #sessions-directory=/usr/share/lightdm/sessions:/usr/share/xsessions:/usr/share/wayland-sessions
