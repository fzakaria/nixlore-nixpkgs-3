From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yandex-disk: fix the url; introduce systemd.service
Date: Sat, 12 Apr 2014 18:17:52 +0000
Message-ID: <2228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2228
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yandex.com seems to remove the old versions of the application too quickly. This patch does version bump 0.1.2->0.1.4 and also adds a simple systemd service.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2228
base-commit: 31c394abef87047b2dc8676cbb42dee467ff1a9b
