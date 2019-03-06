From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openblas: build broken on aarch64 (master & release 19.03)
Date: Wed, 06 Mar 2019 11:59:02 +0000
Message-ID: <56949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56949
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It looks like that https://github.com/NixOS/nixpkgs/pull/56216 broke the build on aarch64:
```
gfortran: error: unrecognized command line option '-m64'
```

### Steps to reproduce
For example see https://hydra.nixos.org/build/89399945 for a build log.

CC @ttuegel @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56949
