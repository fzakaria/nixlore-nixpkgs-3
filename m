From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] connman: new packages ConnMan v1.20 and connman-ui
Date: Sat, 04 Jan 2014 01:29:33 +0000
Message-ID: <1456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1456
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

connman: connection manager, lets say its a replacement for NetworkManager, it comes with dbus and command line interfaces
connman-ui: tray icon and its menu, its a bit buggy, I am running it in supervisor...

I have been using ConnMan on NixOS for half a year now, and is quite reliable, well .. in that time I did not have to restart any network related services, and yes it has its problems like connecting to eduroam (not tested with this version), and for VPN you have to write own config (which is quite easy to do)

also added myself to maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1456
base-commit: 153b4ccf7148aaaa3761f546d43743775ea143ca
