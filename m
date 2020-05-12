From: "GregorySchwartz" <GregorySchwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rWrapper does not propogate environmental variables
Date: Tue, 12 May 2020 14:51:43 +0000
Message-ID: <87670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87670
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using a non-library that uses R, such as `inline-r` in Haskell, `R_LIBS_SITE` and `R_LIBS_USER` to not get changed in the program, leading to wrong libraries and wrong `PATH` R versions being used.

**To Reproduce**
Steps to reproduce the behavior:
Install `inline-r` and `rWrapper` with some packages.
Try using `HaskellR` with the `rWrapper` libraries.

**Expected behavior**
Correct R path and libraries used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87670
