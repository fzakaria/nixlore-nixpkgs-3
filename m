From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos networking module: resolvconf + dnsmasq
Date: Sun, 06 Sep 2015 17:35:48 +0000
Message-ID: <9683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9683
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- keep /etc/resolv.conf static when using dnsmasq
- make resolvconf restart dnsmasq after an update

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9683
base-commit: ee7e17c6a79d2d931debaa7ee24eef0a0cde6593
