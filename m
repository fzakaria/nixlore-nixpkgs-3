From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chrony: Add readline and libcap (on Linux) as dependencies
Date: Thu, 23 May 2013 02:57:53 +0000
Message-ID: <552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcap is needed for chronyd to drop privileges when starting up.
readline was added as a convenience for when using chronyc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552
base-commit: 229661eed38a95f2f29095b1f8837d5731d6752c
