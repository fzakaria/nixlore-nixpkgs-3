From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth Plasmoid needs bluez-qt to be installed
Date: Thu, 28 Jul 2016 16:24:46 +0000
Message-ID: <17344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17344
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Bluetooth Plasmoid needs `bluez-qt` to be installed. The latter is installed automatically if Bluetooth is enabled on the system. We should move the Plasmoid to its own package which will also only be installed if Bluetooth is enabled.

See also #17235.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17344
