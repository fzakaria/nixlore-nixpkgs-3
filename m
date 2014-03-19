From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Systemd Upgrade Patches
Date: Wed, 19 Mar 2014 09:47:26 +0000
Message-ID: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far version 211 seems to be working in a basic capacity and passes the simple and login tests. At this point I'd like more people to test out the patch set for more complicated sets of services.

TODO:
Rebase the changes from edolstra/systemd. I would prefer that this be done by creating a NixOS/systemd repository to keep track of the changeset.

Integrate our networking modules with systemd-networkd

Fix visible errors generated from some of the services (The rebase will cover some of these).

Perform more testing of unintended side effects.

Test the arm patch which I'm sure doesn't even apply correctly anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1985
base-commit: 3f01caa89f5f65cb55632ce2815ede33440aa9be
