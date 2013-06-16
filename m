From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add cgminer, crypto currency mining application and all relevant dependecies
Date: Sun, 16 Jun 2013 21:48:45 +0000
Message-ID: <638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/638
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request is updated and rewritten #452 pull request, which is now closed in honor of this pull request.

Packages introduced here:
- amdapp-sdk, amd opencl sdk
- amdadl-sdk, amd display library, for gpu statistics
- cgminer, crypto currency mining application

These packages are tested on my mining rig deployed with nixops. I'm running this for about few months and all relevant bugs have been patched.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/638
base-commit: ccda14879efd818b17a0b85bb0c3a512c1ebf84d
