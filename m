From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] update Python packages psycopg2, sqlparse, and pgcli
Date: Wed, 02 Oct 2019 15:17:23 +0000
Message-ID: <70257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70257
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `pgcli`: update from 2.0.2 to 2.1.1
* `sqlparse`: update from 0.2.4 to 0.3.0
* `psycopg2`: update from 2.7.7 to 2.8.3

We have one test suite failure in pgcli, which looks harmless, though. I have reported it upstream in https://github.com/dbcli/pgcli/issues/1104.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70257
base-commit: bf3360cdcfee144ce349457b248de3b93aee3c3d
