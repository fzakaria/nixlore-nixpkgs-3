From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: update default version to 4.9
Date: Thu, 07 May 2015 03:17:54 +0000
Message-ID: <7738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7738
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the changes are complete or correctly executed; mostly I want to start the conversation regarding making the change, and kick off tests. It might also be desirable to switch straight to 5.1, which has improved support for recent iterations of the standard. In particular, 4.9 has partial C++14 support, which 5.1 brings much closer to completion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7738
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
