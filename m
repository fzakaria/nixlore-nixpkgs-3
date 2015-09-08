From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remove desktopManagerHandlesLidAndPower
Date: Tue, 08 Sep 2015 16:15:36 +0000
Message-ID: <9727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9727
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on https://github.com/NixOS/nixpkgs/pull/9642, the option
is not necessary because all desktop managers already stopped handling
it (and delegated to systemd).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9727
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
