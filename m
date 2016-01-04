From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP pythonPackages.scipy: 0.16.1 -> 0.17.0
Date: Mon, 04 Jan 2016 09:16:35 +0000
Message-ID: <12129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12129
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Do not merge

This updates scipy to the latest RC. Unfortunately we get a segmentation fault when using OpenBLAS. With Atlas+Lapack the segfault does not occur (see https://github.com/scipy/scipy/issues/5620) and scipy builds/works fine. 

I'll eventually change this PR to update to the latest release instead of RC.
cc @adnelson

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12129
base-commit: f18317885a51ec613d05762c04a7e5cd745d5768
