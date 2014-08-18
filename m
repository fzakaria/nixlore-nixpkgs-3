From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos: don't set variables for gstreamer-0.10 (fix #3652)
Date: Mon, 18 Aug 2014 06:03:15 +0000
Message-ID: <3653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3653
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS shouldn't set  `GST_PLUGIN_PATH` and  `GST_PLUGIN_SYSTEM_PATH` anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3653
base-commit: 8b131007107e6929d780166f8030cb903b298244
