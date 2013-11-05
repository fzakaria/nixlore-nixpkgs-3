From: "zefhemel" <zefhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Removed unnecessary mkIf in elasticserach
Date: Tue, 05 Nov 2013 07:52:32 +0000
Message-ID: <1172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1172
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole block is already wrapped in cfg.enable and this breaks some things.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1172
base-commit: d9c13a73c21d656bdbfa6802b1d8b823f9efa588
