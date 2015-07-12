From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] chrony: 2.1.1 -> 2.2 & service improvements
Date: Sun, 12 Jul 2015 06:04:21 +0000
Message-ID: <8758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8758
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates chrony to ~~2.1.1~~ 2.2 and brings the service module in better shape.

Disabling `ntpd.service` and fetching `services.ntp.servers` as default was done to mimic the behavior of the timesyncd service module.

cc @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8758
base-commit: 137cadb66bbe23459e3e2b051c8d24a9351db1b7
