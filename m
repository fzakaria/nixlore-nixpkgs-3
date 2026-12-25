From: "madashti23" <madashti23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rewuu-cli: init at 1.0.0
Date: Fri, 25 Dec 2026 21:00:47 +0000
Message-ID: <607395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607395
X-GitHub-Login: madashti23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225210047.FVykyD5S61DbOUloZTLeKqORHrr43VSW-kjnP87VO04@z>

## Summary

Adds `rewuu-cli` 1.0.0 at `pkgs/by-name/re/rewuu-cli/package.nix` — a small CLI for the Rewuu Feedback Forms API, installed from upstream's shell script and wrapped so `curl` and `jq` are on `PATH`.

A separate commit, `maintainers: add madashti23`, adds the maintainer entry to `maintainers/maintainer-list.nix` (inserted alphabetically after `macronova`).

- Upstream: https://github.com/madashti23/rewuu-cli-docker (MIT), commit `ecbe00ccd93b3acc4619a4031e7a800289110d68`
- Homepage: https://rewuu.com

## Disclosure

This derivation and PR were drafted with AI assistance (OpenClaw) and submitted on behalf of the upstream maintainer, `madashti23`. The two commits carry an `Assisted-by:` trailer naming the tool and model. `madashti23` is the accountable submitter and reviews the diff before marking this draft ready for review.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607395
base-commit: 2d72c13a15e35591cb88c1d21178f9c9ed0e2e57
