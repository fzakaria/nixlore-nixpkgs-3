From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nettools for Darwin
Date: Wed, 06 Jul 2016 21:53:59 +0000
Message-ID: <16764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16764
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now the "net-tools" package is required by quite a few different packages: https://github.com/NixOS/nixpkgs/search?q=nettools

The following commands are included:
- arp(8)
- hostname(1)
- ifconfig(8)
- ipmaddr
- iptunnel
- mii-tool(8)
- nameif(8)
- netstat(8)
- plipconfig(8)
- rarp(8)
- route(8)
- slattach(8)

Some of these should be available in Mac OS X. We should provide some sort of cross platform package that packages these tools.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16764
