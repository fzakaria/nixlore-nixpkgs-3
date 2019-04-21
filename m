From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/hardened: option to use hardened-malloc systemwide
Date: Sun, 21 Apr 2019 11:23:31 +0000
Message-ID: <59955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59955
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the best way to go about this, but seems to "work", in that e.g., double free is detected & killed.

Not enabled by the hardened profile for now, needs a bit of testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59955
base-commit: ea9161e0955fd9fcc330471464f24ebc4aedaae1
