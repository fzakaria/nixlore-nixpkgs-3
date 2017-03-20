From: "Adjective-Object" <Adjective-Object@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glm@0.9.6.1 -> 0.9.8.4, include built glm.pc
Date: Mon, 20 Mar 2017 15:34:51 +0000
Message-ID: <24129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24129
X-GitHub-Login: Adjective-Object
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The distributed glm releases do not include the cmake generated glm.pc pkg-config file. This pull builds them with cmake and includes them in the build output

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) (N/A, glm is a header-only library)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24129
base-commit: 020791f7e10533dcd702121b047c5b74e88512f7
