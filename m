From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Python: Fixed-point combinator
Date: Mon, 01 Aug 2016 15:52:58 +0000
Message-ID: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Use fixed-point combinator for `python-packages.nix`.

Follow-up of #16784.
- [x] use combinator
- [x] fix Python 3 buildEnv
- [ ] document changes, this will break current overriding
- [x] `pythonFull`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17428
base-commit: 28f03219d5b7ab52e56fea08933bcd1fc56b0327
