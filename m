From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: use idiomatic overlay names in the python manual example
Date: Sat, 09 May 2020 22:04:01 +0000
Message-ID: <87440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87440
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An overlay by any other name would function just as well, but we generally use
`self: super:` for the regular overlays, and `python-self: python-super`.

Another improvement after reading thorugh the docs from #87094

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87440
base-commit: d373d80b1207d52621961b16aa4a3438e4f98167
