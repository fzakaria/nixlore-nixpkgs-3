From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra broken and blocking channels -- aborted tested jobs on Packet hosts
Date: Sat, 07 Sep 2019 08:01:44 +0000
Message-ID: <68247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68247
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most common issue affecting the tested jobs appears to be this:

> Aborted: cannot connect to ‘root@67c9c299.packethost.net’: Warning: Permanently added the ED25519 host key for IP address '147.75.33.175' to the list of known hosts. error: could not set permissions on '/nix/var/nix/profiles/per-user' to 1777: No space left on device

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68247
