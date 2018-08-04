From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia 396 Drivers
Date: Sat, 04 Aug 2018 16:02:16 +0000
Message-ID: <44461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44461
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The drivers in Nixpkgs need to be updated to 396 since it's been out of beta for some time now and comes with lots of performance and bugfixes. With this release nvidia is also dropping 32-bit support entirely so we may need to branch off the latest 390 drivers for 32-bit systems and 396 for 64-bit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44461
