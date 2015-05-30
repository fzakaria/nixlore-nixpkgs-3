From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus-mesos-exporter: Fix misplaced dependencies
Date: Sat, 30 May 2015 19:04:26 +0000
Message-ID: <8076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8076
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goPackages.mesos-stats doesn't actually have any dependencies of its
own; the mesos_exporter app does.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8076
base-commit: b462c7908ff25cb0a9cc972ad376335fcb0f8811
