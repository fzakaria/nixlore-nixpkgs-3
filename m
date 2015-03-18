From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidiabl: fix builds for other kernel versions than current
Date: Wed, 18 Mar 2015 01:21:43 +0000
Message-ID: <6869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6869
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The makefile for this package uses `uname -r` internally, so it won't compile for any other kernel than the currently running one. This PR should fix that using another makeflag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6869
base-commit: fd60b5f496ae7fcfe1c7dc1e9aa107e7dab914d7
