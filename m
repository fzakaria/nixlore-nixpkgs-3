From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: add upstreamSystemWants option
Date: Fri, 27 Jun 2014 09:24:42 +0000
Message-ID: <3106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3106
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need this for some lxc implementation like libcontainer docker, to disable uneeded targets, which fail at boot time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3106
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
