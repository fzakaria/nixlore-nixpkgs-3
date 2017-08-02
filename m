From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support configuring NTP from DHCP
Date: Wed, 02 Aug 2017 15:34:10 +0000
Message-ID: <27874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27874
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we can specify a list of NTP servers explicitly, and we can configure arbitrary hooks for the `dhcpcd`, but we can't hook the two together and tell our NTP daemon to talk to the NTP servers advertised over DHCP. We can probably hack something together with some hooks but it would be nice to get first-class support for the feature.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27874
