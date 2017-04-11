From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: use boolToString function
Date: Tue, 11 Apr 2017 16:16:33 +0000
Message-ID: <24830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24830
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Lots of modules define a function to convert bools to `"true"` or `"false"`, so there should be a function in the library for doing exactly that. Using `toString` on a bool returns `"1"` or `""` instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24830
base-commit: 54fff9ec1a9e7425926eadffada0268351536926
