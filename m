From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rkt: bump to v0.10.0
Date: Sun, 25 Oct 2015 00:01:11 +0000
Message-ID: <10590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10590
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bump stage1 base image to v794.1.0 according to upstream release
- make use of BUILDDIR environment variable to control output path
- make use of the configure option for the stage1 image path and the stage1 base image path
- add myself to the list of maintianers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10590
base-commit: bf1d8f0b7508b740e7c1a60e1df13158f2f3918b
