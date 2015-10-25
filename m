From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] darwin: erlangR18 + rabbitmq_server: add needed inputs
Date: Sun, 25 Oct 2015 13:12:02 +0000
Message-ID: <10603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10603
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because wxmac is currently broken, builds only with wxSupport = false

I added darwin buildInputs only to R18, because it's the current default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10603
base-commit: 82d88b5bcb68d7c039aa689210512cf08aedb22c
