From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm: 3.7.1 -> 3.8.0
Date: Thu, 10 Mar 2016 01:04:20 +0000
Message-ID: <13801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13801
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against staging from #13772:
###### Things done:
- [x] Built on platform(s): NixOS / Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] Update [zig compiler](https://github.com/andrewrk/zig) to llvm 3.8.0 and build it with clang 3.8.0 and all tests pass.
- [ ] Regression test against other packages in the repository
###### More

See also #12759 

cc @lovek323 @viric @7c6f434c @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13801
base-commit: fabbd0f0f7fdb536f56d73487aec198c24163fd0
