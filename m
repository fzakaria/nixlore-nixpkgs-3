From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch to systemd-networkd
Date: Tue, 22 Sep 2015 14:18:17 +0000
Message-ID: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we have two implementations of the basic network options (like `networking.interfaces`), namely the old scripted implementation, and systemd-networkd. We should make the latter the default and (eventually) drop the former.

This would also remove dhcpcd and possibly replace openresolv by systemd-resolved.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10001
