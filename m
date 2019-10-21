From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos modules and dbus session?
Date: Mon, 21 Oct 2019 18:26:56 +0000
Message-ID: <71567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71567
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should I make a systemd service in my module that needs dbus session?
Currently it doesn't work
`Failed to connect to session bus for device reservation: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11`
because `DBUS_SESSION_BUS_ADDRESS` is not exported by systemd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71567
