From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] new package : Cinnamon-session
Date: Sun, 08 Dec 2013 20:43:12 +0000
Message-ID: <1344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is 3 / 10 packages for the cinnamon-desktop.

I have used this :  ${glib}/bin/glib-compile-schemas $out/share/glib-2.0/schemas/ 
because otherwise I cannot take care that the schemes are compiled which Cinnamon need. 

Roelof

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1344
base-commit: b36ed39f2ea78227719505189bd90ebf11a63165
