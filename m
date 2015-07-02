From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] NixOS: Make it possible to disable running resolvconf in an activation script.
Date: Thu, 02 Jul 2015 20:21:53 +0000
Message-ID: <8606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8606
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use my own network configuration system which directly manages resolv.conf, and this activation scripts breaks my DNS configuration every time I run nixos-rebuild switch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8606
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
