From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] consul: revert to stable 0.5.2 rather than a snapshot
Date: Sat, 29 Aug 2015 20:49:53 +0000
Message-ID: <9536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9536
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follup to #9515: It appears that Prometheus doesn't actually require an
unreleased version of Consul.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9536
base-commit: 26f9ea6dd5d93e8d39303c31a757c42dc602b304
