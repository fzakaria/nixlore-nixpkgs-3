From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to have systemd unit files disabled at boot?
Date: Sun, 11 Sep 2016 18:31:11 +0000
Message-ID: <18517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18517
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I would like to have systemd unit files available on my system, yet not enabled. Currently, setting `enable = false;` on a unit file makes it a symlink to /dev/null.

Although this is conventional for unit files such as `serial-getty@ttyS0` (mentioned in the manual), I would like to have unit files ready to start on my machine if I request so. E.g., I would like to start the syncthing service manually or I am on a network where a specific network mount described using a systemd mount unit is possible. Is there any way to accomplish that already?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18517
