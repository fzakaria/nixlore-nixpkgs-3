From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pytest-html: init at 2.1.0
Date: Thu, 12 Mar 2020 00:19:49 +0000
Message-ID: <82363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82363
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Abstract
- Adds [pytest-html](https://github.com/pytest-dev/pytest-html), a pytest plugin that enables the generation of test reports in html.
- Adds [pytest-metadata](https://github.com/pytest-dev/pytest-metadata) as it is required by pytest-html.

###### Things done

- [x] Tested the generation of html test reports with the packages added in this PR on [my project that uses them](https://framagit.org/batsim/batsim/-/blob/master/release.nix#L81), everything seems fins.
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82363
base-commit: 73fa45693c4aa1149c165edae603da3f2343f35a
