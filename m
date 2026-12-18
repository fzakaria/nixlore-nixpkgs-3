From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apx: 2.4.5 -> 3.1.2
Date: Fri, 18 Dec 2026 09:17:25 +0000
Message-ID: <604119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604119
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- APX: 2.4.5 -> 3.1.2
- Vanilla APX configs: 1.0.0 -> 1.1.1
- Configuration paths and Vanilla OS SDK compatibility
- Shell completions
- Automatic update script: missing `nix-update` dependency

Changelogs:
- https://github.com/Vanilla-OS/apx/compare/v2.4.5...v3.1.2
- https://github.com/Vanilla-OS/vanilla-apx-configs/compare/v1.0.0...v1.1.1

Resolves #604036

I haven't tested the changes myself yet, so I would appreciate it if someone could help with testing. Since APX is not a system-critical package, I'm opening this pull request in the meantime.

AI assistance: ChatGPT (GPT-6.2) was used for code development and English translation.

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604119
base-commit: 96980a90b9ea22f7a5a1739469c1b39385f08215
