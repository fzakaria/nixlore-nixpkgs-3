From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos docs: show references to packages
Date: Wed, 13 Jan 2016 11:12:28 +0000
Message-ID: <12357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12357
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implements #10039.
- See commit messages for details.
- Is there any other reason to use `mkDefault`? Should most of the uses be killed? (I know relatively little about the nixos module system.)
- I noticed there's a platform dependence in some defaults, meaning that we would get (slightly) different docs for 32-bit systems. For now I assume those are small enough to ignore in the hydra-built docs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12357
base-commit: 6ea56a46fb9a8eed9acd9e341cf2ae1c90d52944
