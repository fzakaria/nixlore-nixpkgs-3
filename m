From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python34 pillow: add build input lcms2
Date: Thu, 10 Mar 2016 06:08:16 +0000
Message-ID: <13806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13806
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- Built using nix on ubuntu
- Tested using `nix-shell -I nixpkgs=repo/nixpkgs -p python34Packages.pillow -p python34Packages.scipy --pure --run python3` and using scipy's imsave
- Note that previously the above command would not build: python34Packages.pillow appears to be broken (at least on Ubuntu)

Sorry, I am not using NixOS to test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13806
base-commit: 8c44d5bea3836ec96a8ea76c8c3466d99ddec182
