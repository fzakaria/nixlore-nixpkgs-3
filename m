From: "hbunke" <hbunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages: fixed and updated goobook
Date: Tue, 28 Apr 2015 10:32:59 +0000
Message-ID: <7610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7610
X-GitHub-Login: hbunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goobook didn't work because dependency package 'six' has been in buildInputs
but should be in propagatedBuildInputs.

Also: updated goobook to 1.6

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7610
base-commit: 69116f8fc93edf64c641c4f6dd74d65c86b9bd11
