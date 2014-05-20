From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] network-manager: Fix all plugins to use gnome3 and gtk3, like nm-applet does
Date: Tue, 20 May 2014 18:38:48 +0000
Message-ID: <2708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2708
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this makes sense, because now all the plugins will be gnome3 gtk3
based, the same way nm-applet is.

I also removed networkmanager_pptp_gnome variation of networkmanager_pptp
package, because i think no variation is needed and gnome support should
be on by default like in other plugins.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2708
base-commit: fdd56d55047560a8a9b4ab2f4ecac9b3b89273f0
