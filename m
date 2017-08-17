From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openshift: 1.5.0 -> 3.6.0
Date: Thu, 17 Aug 2017 15:13:56 +0000
Message-ID: <28345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28345
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Unfortunately, `oc cluster up` still does not work after this update (but neither did it work on 1.5.0)</s>

- Updated from 1.5.0 to 3.6.0 (this is just the next version, but Red Hat did quite the version bump there)
- Added 'v' to the version; it is used by `oc cluster up` to determine  which image should be downloaded.
- Added myself as a maintainer.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28345
base-commit: 7326ab13a90565ff4e23fbcd5f092dd8cda275dc
