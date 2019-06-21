From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add NodeJS v10 to nixos-small channel
Date: Fri, 21 Jun 2019 08:59:17 +0000
Message-ID: <63605.patch.2084c45da46e@nixpkgs.nixlore.dev>
In-Reply-To: <63605@nixpkgs.nixlore.dev>
References: <63605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63605/commits/2084c45da46e7bd49bed98ae03a030565697ee0b
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v10 is the LTS but it is a breaking change to make it the default on 18.03 so it would be good to add it as build.
---
 nixos/release-small.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 4bfb9a423f7d..ff47f9c6c808 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -71,6 +71,7 @@ in rec {
       mysql
       nginx
       nodejs
+      nodejs-10_x
       openssh
       php
       postgresql
