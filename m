From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tetraproc: refactor
Date: Thu, 28 May 2015 06:16:41 +0000
Message-ID: <8033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8033
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I got all of them now with: #8032 #8025 #8031

jaaa and tetraproc will fail to build because they are codependent on libclthreads & libclxclient, they just got split into multiple PR's

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8033
base-commit: 4d12ea8311c8a55bd905ed4b9d5480481c4c3726
