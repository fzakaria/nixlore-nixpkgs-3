From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ppp: enable ipv6 support
Date: Mon, 10 Jun 2013 23:12:45 +0000
Message-ID: <609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networkmanager requires pppd to have ipv6 support for managing mobile
connections since version 0.9.5.95, ref. to commit 7575f4d [1] or mailinglist [2].

i also thought about setting it up as an option which is only pulled in by nm, but i don't see enough benefit for the added complexity.

footnotes:

[1] http://cgit.freedesktop.org/NetworkManager/NetworkManager/commit/?id=7575f4d1e451a006e4ddd9cc6caa664ce07df83f

[2] https://mail.gnome.org/archives/networkmanager-list/2012-October/msg00053.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609
base-commit: dbcfef8c4149f638d662c189aebb21e9bb250626
