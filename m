From: "DanielSRojo" <DanielSRojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] AIDA-X: init at 1.1.1
Date: Sat, 02 Jan 2027 09:41:51 +0000
Message-ID: <610497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610497
X-GitHub-Login: DanielSRojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102094151.S_Ei1WPoD954aHsJN11dm2g6BAe9yTpZ4WlBTJ0S_cU@z>

An amp model player for AI-trained neural captures of guitar gear.

A PR for this package was closed without merging a couple years ago (#295513). A reviewer asked to build from source. I added myself as maintainer.

Homepage: <https://github.com/AidaDSP/aida-x>
Changelog: <https://github.com/AidaDSP/aida-x/releases/tag/1.1.1>

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610497
base-commit: 3a6828463a3a08adc80340b4815da76e0116a658
