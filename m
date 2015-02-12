From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/consul: fix on containers
Date: Thu, 12 Feb 2015 18:16:04 +0000
Message-ID: <6316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6316
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do not depend on network devices, containers do not have them

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6316
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
