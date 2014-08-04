From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bind: Expand to all unix platforms.
Date: Mon, 04 Aug 2014 20:16:22 +0000
Message-ID: <3464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3464
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built this successfully on OS X 10.8.4.

I have not done extensive testing as I only need the `named-checkzone` command and do not intend to run the daemon.

Is there other testing I should do, or can this be enabled on `unix`, or perhaps `darwin ++ linux`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3464
base-commit: 285741865951ae08c057272ccf22dbe0c3ad0516
