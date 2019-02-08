From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request for `nix-build` to have a flag that disables the `checkPhase`.
Date: Fri, 08 Feb 2019 01:09:13 +0000
Message-ID: <55425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55425
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a feature request. I would find it quite useful to have a flag with `nix-build` to skip the `checkPhase`. I know this is possible by overriding the derivation, wouldn't having a flag for this be way more convenient so that it can be done on the command line instead.

The main reason for this is that in some cases tests cannot be run on the machine where the build is occurring. For example I have an application that has a `checkPhase` running tests that involve the GPU. But on machines without the GPU they can still build the output, but cannot run the tests.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55425
