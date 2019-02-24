From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dask is broken due to pythonPackages.partd
Date: Sun, 24 Feb 2019 03:33:42 +0000
Message-ID: <56276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56276
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure but I believe this is related to the newest version of pandas. I checked and the current partd testing on travis is using an old pandas version https://travis-ci.org/dask/partd/jobs/441023793#L633

### Steps to reproduce

nix-build -A python3Packages.partd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56276
