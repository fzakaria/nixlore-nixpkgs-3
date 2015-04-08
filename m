From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bumped blink version to 1.2.2
Date: Wed, 08 Apr 2015 23:07:52 +0000
Message-ID: <7280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7280
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blink wasn't working for me (sipsimple was missing lxml python dependency), so in the process of fixing it I bumped the version to 1.2.2. It looks like this version adds video chat.

Some of the code around the old patch changed, so I made a new patch.

Upstream doesn't seem to keep old versions of blink source archives around, which is a bit of a problem. In the future I might change this to use a tagged reference to their source repo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7280
base-commit: c48051daf886b9698a174076b78c1497549f3223
