From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git, gpgme: use default texinfo
Date: Sat, 08 Sep 2018 23:11:06 +0000
Message-ID: <46404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46404
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I don't see any issues with building against `texinfo6` or in generated infopages. No more `texinfo5` on my system.

###### Things done

- [X] Built the whole system on top of this revision.
- [X] Writing from that system. No issues.

Merge at will. I would also backport to 18.09, since this reduces common closure size somewhat because of the change to `git`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46404
base-commit: 131c507694b212da3bbee728ea4c7c2c14433471
