From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Record failures in published channels?
Date: Thu, 03 Aug 2017 14:31:04 +0000
Message-ID: <27904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27904
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's say someone's on a channel like `nixos-unstable`. They ask to build a package and it's not cached because Hydra tried to build it and failed. The user will also try to build the package, and the build will almost certainly fail again for the user, giving a poor experience. It might even be one of those quintessentially slow builds that takes a couple of hours before failing for a stupid reason, maximizing frustration.

A better user experience would be a way to record (or look up) that Hydra tried to build the thing but failed. Depending on the solution, this ticket might belong more in Nix than Nixpkgs, but I'm leaving it here for now as there are more eyeballs on it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27904
