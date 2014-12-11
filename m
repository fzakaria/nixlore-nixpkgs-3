From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchShebangs function doesn't patch all files
Date: Thu, 11 Dec 2014 08:10:58 +0000
Message-ID: <5291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5291
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of a build failing: http://hydra.nixos.org/build/17825773

Couldn't find the reason why it's not patching that file, using sed for the time being.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5291
