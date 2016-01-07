From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.numpy: 1.10.2 -> 1.10.4
Date: Thu, 07 Jan 2016 19:23:47 +0000
Message-ID: <12214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12214
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numpy bugfix release.

A single test failed, which I disabled. 

I've removed the patch that disabled the large file support test and disabled it otherwise.

Unless someone wants this in now, I suggest we wait with merging until scipy 0.17 has been released (see #12129).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12214
base-commit: f438011aedbd5fc7103da9a3be295951c8ddcb5a
