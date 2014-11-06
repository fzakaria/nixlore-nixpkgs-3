From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa_noglu.out now depends on LLVM
Date: Thu, 06 Nov 2014 10:01:32 +0000
Message-ID: <4853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4853
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `out` output of `mesa_noglu` now has a runtime dependency on LLVM, which was not the case in 14.04. This seems to be due to the libraries in `lib/gallium-pipe`. Maybe these should be in the `drivers` output? @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4853
