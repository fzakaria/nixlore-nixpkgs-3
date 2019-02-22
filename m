From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Reclassify printer drivers erroneously marked as GPL
Date: Fri, 22 Feb 2019 19:34:20 +0000
Message-ID: <56218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56218
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some CUPS printer drivers were marked as being GPL.
This changes them to reflect their actual, unfree licence.

###### Motivation for this change

The licence listed for some printer drivers was incorrect.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56218
base-commit: e48e6ca40a7d4c5ea842ecbca1b62a7e2bc0888d
