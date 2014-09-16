From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustc: fixed build after 7068828389390dca066fb1062bd27148d49339d4
Date: Tue, 16 Sep 2014 11:54:22 +0000
Message-ID: <4115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4115
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit changed the patch to work for the new HEAD, but that new
patch breaks 0.11. I made two patch for the two versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4115
base-commit: 9bd66b24d9d0afbc2b9f96011e1dcdb03dd01563
