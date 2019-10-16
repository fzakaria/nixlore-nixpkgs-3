From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3: switch to python38 for 20.09
Date: Wed, 16 Oct 2019 08:44:26 +0000
Message-ID: <71220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71220
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Use `python38` as `python3` for 20.03.

1. Let Hydra build `python38Packages`
2. If sufficient packages work for 20.03 we can switch, otherwise we remain at 3.7.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71220
