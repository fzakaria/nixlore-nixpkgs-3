From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix build-fhs-chrootenv mount script
Date: Wed, 22 Oct 2014 08:40:43 +0000
Message-ID: <4611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4611
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mount script in build-fhs-chrootenv has 'steam' hardcoded in one place instead of the chrootenvDest.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4611
base-commit: 0c968c9a0ef16e1500915b93a4bd884e32c1f01e
