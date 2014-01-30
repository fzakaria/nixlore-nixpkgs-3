From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] oraclejdk7: add missing dependencies
Date: Thu, 30 Jan 2014 17:28:07 +0000
Message-ID: <1636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1636
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were some dependencies missing from oraclejdk7. I'm not sure if these belong to the swingSupport section, they didn't look like they were a part of swing. Maybe just remove the swingSupport flag?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1636
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
