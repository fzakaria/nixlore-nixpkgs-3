From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual should tip nixos container users to add system.stateVersion
Date: Sat, 04 Nov 2017 01:04:03 +0000
Message-ID: <31220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31220
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was believing that NixOS containers would inherit the host's `system.stateVersion`, though, that's part of me not really paying attention. Nothing was explicit in making me believe so, I assumed that it might be managed.

I think that it's important to remember the users of containers that they should use `system.stateVersion`, especially since the example is using PostgreSQL, which in the transition from 17.03 to 17.09 has breaking changes. By following the manual, it is possible to break a working system.


(I'm tracking the issue instead of opening a PR since I'm not a technical writer, and I don't know really know how to formulate this in a concise manner and clearly enough.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31220
