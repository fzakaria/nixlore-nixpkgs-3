From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nox: use propagatedBuildInputs instead of pythonPath
Date: Thu, 03 Sep 2015 10:18:27 +0000
Message-ID: <9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9633
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, when accessing Nox via Python, the dependencies will be
available.

cc @madjar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9633
base-commit: 126d8dba964b3c058399ffe38ba0b99e6194c98d
