From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] DOC: update naming of packages
Date: Thu, 28 Jul 2016 08:41:40 +0000
Message-ID: <17331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17331
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Clarify what the name of a package is when the package when the package is not a release but a commit from a repository (6fc624b, #12539)
- Drop the lowercase requirement and instead do stick to upstream name since this should minimize confusion and make it easier when generating package sets (6fc624b, #11052).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17331
base-commit: 62ba6b07f23dc4149d754aa92fed9d9e844c77fd
