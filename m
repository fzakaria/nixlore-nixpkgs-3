From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openwebstart: init at 1.14.1
Date: Thu, 17 Dec 2026 11:48:29 +0000
Message-ID: <603648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603648
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217114829.GH4MU4LVe26kbcNeHtvEh4ridr9yZRqLhmrCEEqxqSs@z>

openwebstart:
- a modern java iced-tea successor
- will replace the current package adoptopenjdk-icedtea-web
   - maintainerless
   - latest release 1.1.8 Oct 28, 2021:
      - should be removed from nixos tree because compromised CAs
      - shoudl be removed from nixos because of missing all >5 Years of security fixes!

https://github.com/karakun/OpenWebStart

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603648
base-commit: 2ace87242c9552268cebb4715f762fdfbd0deb90
