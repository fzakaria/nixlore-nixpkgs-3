From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: throttled Fix Intel CPU Throttling on Linux
Date: Sun, 15 Sep 2019 14:42:47 +0000
Message-ID: <68846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68846
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The CPU package power limit (PL1/2) is forced to a value of 44 W (29 W on battery) and the temperature trip point to 95 'C (85 'C on battery) by overriding default values in MSR and MCHBAR every 5 seconds (30 on battery) to block the Embedded Controller from resetting these values to default.

**Metadata**

* homepage URL: https://github.com/erpalma/throttled
* source URL: https://github.com/erpalma/throttled
* license: mit
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68846
