From: "rszibele" <rszibele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added Nexuiz-2.5.2.
Date: Wed, 01 Jan 2014 14:46:55 +0000
Message-ID: <1440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1440
X-GitHub-Login: rszibele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added Nexuiz-2.5.2.

possible optional TODO's:
- split the DarkPlaces engine so games using it (Nexuiz, Xonotic and others) would not need to compile it seperately. I tried but encountered many problems in both Nexuiz and Xonotic, I might give it a shot some other time again.
- add libOffscreenGecko to nixpkgs and add it to the rpath as Nexuiz searches for it at runtime.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1440
base-commit: 506a30418125d69b22a7e52c1d9dbe5f3bb7450c
