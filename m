From: "johannesloetzsch" <johannesloetzsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/zabbix: fix initial database creation
Date: Wed, 29 Aug 2018 14:13:18 +0000
Message-ID: <45750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45750
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this fix the database setup fails with „could not connect to database postgres: FATAL:  role "root" does not exist“

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45750
base-commit: eecfebdcd35e881dec7992d9e1adc1e62acc8696
