From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Handbrake 0.9.9
Date: Sat, 03 May 2014 23:59:25 +0000
Message-ID: <2487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2487
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds handbrake 0.9.9.

Handbrake has the habit of downloading all it dependencies and compiling them itself, with patches. That has been patched out, and the relevant patches were applied to existing packages (and sent upstream where possible). Several packages didn't need the patches any more in newer upstream versions.
Furthermore, the non-free library faac has been spliced off so it is only added when you allowUnfree.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2487
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
