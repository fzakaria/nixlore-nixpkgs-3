From: "roblabla" <robinlambertz+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gitlab: Mark as broken
Date: Wed, 05 Jul 2017 22:06:11 +0000
Message-ID: <27159.patch.05b88794640a@nixpkgs.nixlore.dev>
In-Reply-To: <27159@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159/commits/05b88794640acfaad132cdca767152155e725a99
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitlab/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index 057b2e56f6d8..26017297e078 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -72,6 +72,7 @@ let
     inherit ruby;
     gemdir = ./.;
     meta = with lib; {
+      broken = true;
       homepage = http://www.gitlab.com/;
       platforms = platforms.linux;
       maintainers = with maintainers; [ fpletz ];
