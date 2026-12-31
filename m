From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: fix build
Date: Thu, 31 Dec 2026 07:53:40 +0000
Message-ID: <609737.patch.577035f27a10@nixpkgs.nixlore.dev>
In-Reply-To: <609737@nixpkgs.nixlore.dev>
References: <609737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609737/commits/577035f27a10265238c732d20c71eecce4c6a758
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aef1842d942dea70ea274c5d93253c980513c9cb)
---
 pkgs/by-name/an/anki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 7630dab4bd08..85075f0713da 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -57,6 +57,7 @@ let
       distro
       markdown
       orjson
+      meteorjson
       protobuf
       requests
       typing-extensions
