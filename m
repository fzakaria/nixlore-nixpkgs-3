From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] elpaPackages: fix typo in midi-kbd
Date: Tue, 15 Dec 2015 18:41:40 +0000
Message-ID: <11750.patch.9f55d3f29f64@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750/commits/9f55d3f29f644b1a0f0aca62a06c1b48a813407c
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/elpa-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/elpa-packages.nix b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
index 00f127a2992f..0f92ded4043e 100644
--- a/pkgs/applications/editors/emacs-modes/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
@@ -66,7 +66,7 @@ self:
       exwm = markBroken super.exwm;
       gnugo = markBroken super.gnugo;
       iterators = markBroken super.iterators;
-      midi-kbd = markBroken super.mini-kbd;
+      midi-kbd = markBroken super.midi-kbd;
       stream = markBroken super.stream;
       tNFA = markBroken super.tNFA;
       trie = markBroken super.trie;
