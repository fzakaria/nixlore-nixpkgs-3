From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Debian 8.0
Date: Thu, 28 May 2015 21:35:23 +0000
Message-ID: <8049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8049
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to add file type logic in debClosureGenerator because Packages.bz2
is not available for Jessie - only Packages.xz is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8049
base-commit: 99273a6716660b5a9bf96989887c6acc038a15fc
