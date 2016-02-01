From: "christopher-l" <christopher-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: fix icons
Date: Mon, 01 Feb 2016 13:17:08 +0000
Message-ID: <12745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12745
X-GitHub-Login: christopher-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icon was not shown (Gnome Shell / preview of `spotify.desktop` in a filebrowser) because of a wrong absolute path in the `spotify.desktop` file. This fixes this and should also allow for custom themes to set the icon correctly.

Tested: working icon.
Not tested: custom themes.

cc @edolstra @ftrvxmtrx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12745
base-commit: 9dbe54afaf4e6f279f7738022409bdd25cc81762
