From: =?utf-8?q?=C5=81ukasz_Jan_Niemier?= <lukasz@niemier.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/interpreters/erlang/generic-builder.nix
Date: Sun, 21 Jul 2019 17:49:34 +0000
Message-ID: <65233.patch.39124ebdbb39@nixpkgs.nixlore.dev>
In-Reply-To: <65233@nixpkgs.nixlore.dev>
References: <65233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65233/commits/39124ebdbb396242af5f056e2c50578e5afba96e
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Daniel Schaefer <git@danielschaefer.me>
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index c4a5ece858df..634aa6e822c2 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -16,7 +16,7 @@
 , enableThreads ? true
 , enableSmpSupport ? true
 , enableKernelPoll ? true
-, ssl ? openssl,
+, ssl ? openssl
 , javacSupport ? false, javacPackages ? [ openjdk ]
 , odbcSupport ? false, odbcPackages ? [ unixODBC ]
 , wxSupport ? true, wxPackages ? [ libGLU_combined wxGTK xorg.libX11 ]
