From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Added to .gitignore
Date: Tue, 26 Nov 2019 23:06:05 +0000
Message-ID: <74297.patch.d62478e5c066@nixpkgs.nixlore.dev>
In-Reply-To: <74297@nixpkgs.nixlore.dev>
References: <74297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74297/commits/d62478e5c0668d74af2aaa89d404e8b41a126249
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.gitignore b/.gitignore
index ec6d0d45aa83..0dc9d6c72d36 100644
--- a/.gitignore
+++ b/.gitignore
@@ -17,3 +17,6 @@ result-*
 /pkgs/development/mobile/androidenv/xml/*
 .envrc
 .direnv
+shell.nix
+.history
+pkgs/applications/search/deezer-downloader/
