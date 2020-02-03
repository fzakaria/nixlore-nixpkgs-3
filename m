From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.dask: build fails due to pandas warnings
Date: Mon, 03 Feb 2020 23:44:32 +0000
Message-ID: <79191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79191
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Dask fails to build due to https://github.com/dask/dask/issues/4568. Fixed by 2.10.1.

Closed by https://github.com/NixOS/nixpkgs/pull/61253. (fixes with simple version bump)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
@fridh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79191
