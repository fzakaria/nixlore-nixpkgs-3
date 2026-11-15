From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] framework-settings: add LRFLEW and nolith as maintainers
Date: Sun, 15 Nov 2026 03:14:49 +0000
Message-ID: <588455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588455
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115031449.KQBY3uSOSWnBYP0s9z2C1o-sXDJ8atFncye06GGIil8@z>

Since [I was the person to submit this package](https://github.com/NixOS/nixpkgs/pull/581660), I figured I should go ahead and register myself as a maintainer for the framework-settings package. This would be the first package I would be a maintainer for here, so feel free to let me know if you want me to change something about my entry in the maintainers list. (I wasn't sure if I should put my real name for the name field, but I usually stick to just the username on GitHub, so I figured that was a better fit for "a name that people would know and recognize you by"). I also wasn't entirely sure if I needed to add a maintainer entry for the subpackage, so I added one just to be safe. Let me know if I should remove that. Also, I'm not sure if I need to do something to indicate myself as a maintainer for the [nixos module](https://github.com/NixOS/nixpkgs/blob/7c4dd840baa49252144616071a441529f8caab87/nixos/modules/programs/framework-settings.nix) for the package as well, but I didn't find any way of doing that.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588455
base-commit: 5470dd841e505d2b8eeac50f4e56da95f4b5a2bd
