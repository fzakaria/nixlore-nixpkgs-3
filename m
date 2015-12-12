From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Updates to ClamAV
Date: Sat, 12 Dec 2015 18:05:29 +0000
Message-ID: <11661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11661
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update ClamAV servcices from upstart "jobs" to systemd.service. 
- Add new service for `clamd`, the ClamAV daemon.

CC and thanks to @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11661
base-commit: 548fbf612fd3ff6408ee633ae9439c2cebd314a1
