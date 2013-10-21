From: "linuxfood" <linuxfood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update fossil to 1.27, and enable the JSON API.
Date: Mon, 21 Oct 2013 18:22:33 +0000
Message-ID: <1107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1107
X-GitHub-Login: linuxfood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fossil 1.24 is pretty ancient, this updates to 1.27, and enables a new feature by default.
The new feature adds one new command, and no new dependencies. I'm not sure what the policy here is, exactly, in nixpkgs, so I can make it off-by-default if that's the way of things.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1107
base-commit: a917b7b0112ddb8473bb27eae16f943ef63ba9f2
