From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] paprefs: clean up dependencies
Date: Tue, 20 Aug 2019 12:45:01 +0000
Message-ID: <67075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.1, paprefs no longer depends on dbus-glib but the dependencies were not refreshed during an automated update.

* https://gitlab.freedesktop.org/pulseaudio/paprefs/commit/b8246d3f9b308770a49861cd2dea4d06cd88554e
* https://gitlab.freedesktop.org/pulseaudio/paprefs/commit/0a5e8a94392df3f1af80d79d8253638b4945078f

While at it, also format inputs for diff friendliness.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67075
base-commit: a14b47b2ad2fa2b2036a135e1d4bee16885e9938
