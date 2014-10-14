From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make QSettings use /run/current-system/sw/etc/xdg instead of /etc/xdg for global settings
Date: Tue, 14 Oct 2014 19:00:49 +0000
Message-ID: <4526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4526
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary due to an acknowledged deficiency in QSettings (https://bugreports.qt-project.org/browse/QTBUG-34919)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4526
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
