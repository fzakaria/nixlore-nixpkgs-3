From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualenv: 1.11.6 -> 13.1.2
Date: Tue, 05 Jan 2016 10:11:18 +0000
Message-ID: <12154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12154
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the new version with Python `2.7`, `3.3`, `3.4` and `3.5` and it seems to work. 

Unfortunately, I had to deactivate the tests as they don't work anymore because of some tmpdir/permissions stuff. It's not that bad because they never really worked in the past (`Ran 0 tests in 0.003s`)

@domenkozar: I think virtualenv should be safe to upgrade, right?

cc @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12154
base-commit: 550fe7f233b7ccd4b3eec8f16a7b3c07b2845549
