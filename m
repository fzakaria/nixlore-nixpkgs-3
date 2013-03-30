From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrading xpra to 0.8.8
Date: Sat, 30 Mar 2013 10:44:38 +0000
Message-ID: <422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xpra was old, so here's a new version, the old one did not even compile

I removed notify, because notify does not compile. I get an error pynotify.c:168:5: error: unknown type name 'GtkWidget' and i was unable to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422
base-commit: afd5257336e3100a28adbe7c8c2f9eb86c6e880c
