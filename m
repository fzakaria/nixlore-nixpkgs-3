From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix regressions caused by mutableUsers
Date: Thu, 03 Apr 2014 11:38:04 +0000
Message-ID: <2114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2114
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, when `mutableUsers = true`, you are now required to specify uids for all users, and IIRC there were some other issues as well. This is a blocker for 14.04.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2114
