From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: quoted urls for RFC45, only the rebuilds
Date: Thu, 02 Apr 2020 20:03:54 +0000
Message-ID: <84130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84130
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is part 2 of the RFC45 cleanup.  There is something peculiar about these particular packages that makes ofborg want to rebuild them after only adding some quotes.  So they were separated from the [main PR](https://github.com/NixOS/nixpkgs/pull/83909).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84130
base-commit: 52f76b890722878b068c95e562ed7c4c97752885
