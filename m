From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] travis: disable for pull requests
Date: Mon, 13 Nov 2017 11:31:17 +0000
Message-ID: <31605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31605
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

travis is too slow for us and confuse contributors, who think they have
to get travis tests green.
We have now pr bots instead.

also see: https://github.com/NixOS/nixpkgs/issues/6652

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31605
base-commit: 2ebcf7dba49cd0804f7614083e5b679fa412219f
