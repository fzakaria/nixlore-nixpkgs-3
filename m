From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gvfs: add mtp support
Date: Mon, 03 Nov 2014 12:20:16 +0000
Message-ID: <4802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4802
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this and "services.udev.packages = [ libmtp ];" MTP works for Nautilus, Thunar and other gvfs-using file managers (tested with Android phone).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4802
base-commit: f496c3cbe4a6a2db88892d14609618e449744ed6
