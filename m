From: "exlevan" <exlevan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mysql: make cleaner directory layout for 5.5.*
Date: Mon, 20 Oct 2014 16:46:21 +0000
Message-ID: <4603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4603
X-GitHub-Login: exlevan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, mysql puts files like README and INSTALL in the root directory, and has unusual directory structure. This patch makes directory layout more typical for Linux distributions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4603
base-commit: 89523966503734908fe15fa0a1147f681a0ee327
