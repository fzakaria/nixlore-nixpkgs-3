From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading Bazel to 2.0 breaks tensorflowWithCuda
Date: Sat, 25 Jan 2020 16:24:41 +0000
Message-ID: <78472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78472
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading Bazel to 2.0 breaks tensorflow build. 

this pull request
https://github.com/NixOS/nixpkgs/pull/76851
breaks
`python37Packages.tensorflowWithCuda`

to reproduce: just try installing `python37Packages.tensorflowWithCuda` with the unstable branch. Or see https://github.com/NixOS/nixpkgs/issues/77771

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78472
