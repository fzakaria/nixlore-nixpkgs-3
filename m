From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix broken patch to nodejs-4-1 when building on Darwin
Date: Sun, 27 Sep 2015 16:03:25 +0000
Message-ID: <10095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10095
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug was introduced by #9941.

The last hunk on the patch was obsolete, just removed it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10095
base-commit: 6070cd09fc8382528788e86d44537a7d9ccdd9f1
