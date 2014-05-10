From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add a function "fetchdir"
Date: Sat, 10 May 2014 14:21:10 +0000
Message-ID: <2600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2600
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function copies the source directory for building.
This is useful if the source is stored in plain directory, not stored in
archive form.

This is implemented similar to fetchfile.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2600
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
