From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/syncthing: run init only if a devices or folders are set
Date: Tue, 28 May 2019 13:48:12 +0000
Message-ID: <62157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62157
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
All Folders/Devices which got added through the webinterface got removed. This fixes that issue

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62157
base-commit: 999b31a6dd01417a1715c69cc55ee6223cf03d1b
