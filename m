From: "jtrakk" <jtrakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declare Syncthing GUI password option
Date: Wed, 15 Apr 2020 22:49:32 +0000
Message-ID: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336
X-GitHub-Login: jtrakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NixOS' [Syncthing service module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/syncthing.nix) doesn't provide a way to set a password on the GUI. Without a password, any user on the machine (if listening on localhost) can see the files being synced.

Syncthing's [`config.xml`](https://docs.syncthing.net/users/config.html) has a `password` field which takes a hashed password and can restrict access to the GUI. Could NixOS provide a configuration option for that field?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85336
