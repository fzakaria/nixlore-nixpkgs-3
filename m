From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bird module: run as user/group `bird`, not `ircd`
Date: Mon, 07 Mar 2016 01:05:04 +0000
Message-ID: <13725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13725
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why this was the case, but it's probably sensible to fix it.
AFAICT, bird doesn't have any persistent state, so I think this should be safe to backport

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13725
base-commit: e82dcd70e44238dd6a9b30cc3359e5a5f0139e8a
