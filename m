From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: language-puppet-1.2 Hydra build request
Date: Sat, 23 Apr 2016 15:07:50 +0000
Message-ID: <14929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14929
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`language-puppet-1.1.5.1` (haskellPackages) released on Mar 14 has never been build by Hydra.
The latest build seems to be http://hydra.nixos.org/build/33370404 and it uses `language-puppet-1.1.5`
I do know the error from `33370404` has been fixed and it does build correctly with the latest `lts` used by nixpkgs (currently lts-5.9)

Is there something I can do to request `language-puppet-1.1.5.1` to be built on Hydra using the `lts-5.x` package set ?

Let me know if there is a better place to discuss the above. Apologies in advance if this is the wrong one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14929
