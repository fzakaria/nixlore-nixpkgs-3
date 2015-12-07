From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shout: fix preStart
Date: Mon, 07 Dec 2015 03:55:25 +0000
Message-ID: <11516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11516
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

preStart must be a string

```
error: The option value `containers.shout.systemd.services.shout.preStart' in `/nix/store/m2hifyqjvqnyq6p1xfy2yjmr3qfp6xa7-nixos-15.09.760.ba0d05c/nixos/nixpkgs/nixos/modules/services/networking/shout.nix' is not a string.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11516
base-commit: f6754747bdf9582807c5e0efb8127885eef762e3
