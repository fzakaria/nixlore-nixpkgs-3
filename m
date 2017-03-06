From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networking/bonds: fix examples
Date: Mon, 06 Mar 2017 12:28:50 +0000
Message-ID: <23555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23555
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the change of the bonding options, the examples were not quite correct.
The diff is over-the top because the new `let` needs everything indented.

Also add a small docstring to the `networkd` attr in the networking test.

- [x] ran the networking tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23555
base-commit: e0908699ff0015f38dc3cdb5b53a69b63f3f082b
