From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: support using gcc plugins
Date: Sat, 06 May 2017 17:49:04 +0000
Message-ID: <25561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25561
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linux 4.8 onwards support gcc plugins.  This patch adds build inputs required to make use of gcc plugins to the generic kernel build environment.

I plan to use this, but thought it'd be good to see if there are any objections to adding this to the generic builder.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25561
base-commit: 22cffa0716de2f3cda9d262a4b7861d534ea9805
