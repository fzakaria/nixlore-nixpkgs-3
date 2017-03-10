From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd enable user-unit globally
Date: Fri, 10 Mar 2017 15:33:24 +0000
Message-ID: <23714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23714
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a option to enable a user unit (or timer or what-else) globally would be nice. This would achieve the same as `systemctl --user --global enable gpg-agent.socket`.
I would have written it myself if I wasn't a noob in Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23714
