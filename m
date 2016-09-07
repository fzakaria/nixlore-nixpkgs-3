From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] radicale service: use "simple" service type
Date: Wed, 07 Sep 2016 21:51:13 +0000
Message-ID: <18406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18406
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes Radicale logging visible through the systemd journal by default. Running Radicale using `-f` (= foreground) makes it emit logging on stdout where systemd will capture it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18406
base-commit: b73b731121c7ce61de2b0c59a304b7a63bdfbb8d
