From: "payaops" <payaops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dictator: init at 5055
Date: Tue, 22 Dec 2026 07:30:43 +0000
Message-ID: <605890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890
X-GitHub-Login: payaops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222073043.3M0RzXjDS8mSeLhwilZSuJWZlF69YbDTZbAiMdY5YYg@z>

it's telegram ai agent for macos and it runs in a linux vm

a source build needs xcode 26 and the telegeam for macos repo telegram also checks the app's signature

i connected to telegram added a model and got a reply

Homepage: https://github.com/TelegramMessenger/Dictator

Assisted-by: Claude Code (claude-opus-5-6), for the package and testing

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605890
base-commit: d1a683c7e1fcad98c35b4a3ef8ea2633ee365f36
