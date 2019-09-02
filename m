From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Support socket activated session dbus
Date: Mon, 02 Sep 2019 12:10:47 +0000
Message-ID: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes are intended to allow the session dbus to be socket activated and the user systemd session to fully work.

E.g., with these changes applied it is, e.g., possible to use `systemctl --user --wait` and manage dbus-activated user services through systemctl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67942
base-commit: 97bfffe7bad60bd70e920bf738effffb7339289e
