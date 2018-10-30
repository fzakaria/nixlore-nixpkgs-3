From: "janisozaur" <janisozaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Compare to `None` using identity `is` operator
Date: Tue, 30 Oct 2018 20:25:39 +0000
Message-ID: <49486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49486
X-GitHub-Login: janisozaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a trivial change that replaces `==` operator with `is` operator, following PEP 8 guideline:

> Comparisons to singletons like None should always be done with is or is not, never the equality operators.

https://legacy.python.org/dev/peps/pep-0008/#programming-recommendations

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49486
base-commit: c3a1c0008baf467886806cd00430de7a9fe89d06
