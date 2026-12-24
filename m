From: "payaops" <payaops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opennow: init at 1.0.8
Date: Thu, 24 Dec 2026 02:27:00 +0000
Message-ID: <606750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606750
X-GitHub-Login: payaops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenNOW is a community-built GeForce NOW client.

OpenNow uses its own bundle for FFmpeg but the package uses the nixpkgs one plus a fix from OpenNOW, so HEVC video doesn't get corrupted when decoded through Vulkan

OpenNow self-update is disabled Nix installs the updates

aarch64 is allowed but it hasn't been tested

signed in played a game sound controller and stream worked

Homepage: https://github.com/OpenCloudGaming/OpenNOW

Assisted-by: Claude Code (claude-opus-5-6), for the package and testing

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606750
base-commit: 32d3ff2b806dc1a3badd3e8439171ae51cad5ace
