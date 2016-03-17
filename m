From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sbcl: add `purgeNixReferences` option
Date: Thu, 17 Mar 2016 17:21:52 +0000
Message-ID: <13997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13997
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- Tested building stuff with the option on; the resulting binaries only need `patchelf --set-interpreter` to get rid of all references.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13997
base-commit: 62b28abd5b7702b35592900118348bb67406f2db
