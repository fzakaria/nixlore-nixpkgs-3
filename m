From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite in release-18.09
Date: Sat, 15 Dec 2018 13:38:34 +0000
Message-ID: <52225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52225
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently the branch `release-18.09` uses `sqlite` 3.25.3 which is probably vulnerable to remote code execution (details currently not disclosed). What is the procedure for bumping to 3.26.0? Direct bump on the branch? Bump in `staging-18.09`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52225
