From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix "Open..." menu items in "deadbeef"
Date: Fri, 03 Oct 2014 20:22:34 +0000
Message-ID: <4378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4378
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While using GTK3, deadbeef gets SIGTRAP when trying to use "Open" menu items because of "not having any GSettings schemas" on KDE. Workarounded by switching to gtk2; I don't want to introduce another dependency.
Also updated my e-mail.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4378
base-commit: 817ebe24ab3c070ff1c127dcc6f2e9e1692e0d86
