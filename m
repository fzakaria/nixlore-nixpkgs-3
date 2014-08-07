From: "frerich" <frerich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Update dnsmasq to new version and enable for OS X
Date: Thu, 07 Aug 2014 19:11:24 +0000
Message-ID: <3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3487
X-GitHub-Login: frerich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using dnsmasq on OS X for quite some time and it works alright, so one of the commits enables the package for OS X. I updated the package to the current dnsmasq version (2.71) while I was at it and also made it use the .xz file instead of the .gz archive since the former is about 30% smaller.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3487
base-commit: e60b0683fabc5e5ab7e97c33fe9066022d60a698
