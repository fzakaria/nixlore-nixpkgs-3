From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix bloomfilter package on 32 bits
Date: Fri, 25 Jul 2014 15:01:49 +0000
Message-ID: <3376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3376
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git-annex derivation depends on bloomfilter and it's currently broken on
i686 because of this.  Upstream bloomfilter pull request already sent, this
is for the meantime.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3376
base-commit: 7acfec9e47e9fc44dfc6a5df80a6bf07f2aa8376
