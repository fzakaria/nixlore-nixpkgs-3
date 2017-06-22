From: "mxxz" <mxxz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] network interfaces: restore bridge slaves
Date: Thu, 22 Jun 2017 13:54:54 +0000
Message-ID: <26765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26765
X-GitHub-Login: mxxz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed slaves not coming back up again after restarting the service. With this fix slaves are saved in a file in /run and restored again after start.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26765
base-commit: 9c57f3b5c05621f0d1c207aa80f20ccc1d79ebfb
