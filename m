From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Tue, 15 Sep 2026 07:14:54 +0000
Message-ID: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071454.u_v5R3-qsFWeFOg6IeS7PpUhGOS2va-QYEiXQUDHAqQ@z>


## Things done

- **python3Packages.openapi-pydantic: 0.5.1 -> 0.6.0** ([Diff](https://github.com/mike-oakley/openapi-pydantic/compare/v0.5.1...v0.6.0), [Changelog](https://github.com/mike-oakley/openapi-pydantic/releases/tag/v0.6.0))
- **python3Packages.py-key-value-aio: 0.4.5 -> 0.4.6** ([Diff](https://github.com/strawgate/py-key-value/compare/0.4.5...0.4.6), [Changelog](https://github.com/strawgate/py-key-value/releases/tag/0.4.6))
- **hindsight-api-slim: relax sqlalchemy dependency**
- **python3Packages.fastmcp_3: init at 3.4.18** ([Changelog](https://github.com/PrefectHQ/fastmcp/releases/tag/v3.4.18))
- **python3Packages.fastmcp: 3.4.18 -> 4.1.8** ([Diff](https://github.com/PrefectHQ/fastmcp/compare/v3.4.18...v4.1.8), [Changelog](https://github.com/PrefectHQ/fastmcp/releases/tag/v4.1.8))
- **music-assistant: drop fastmcp_4 overrides**
- **python3Packages.pydantic-ai-slim: add fastmcp-tasks to the mcp-tasks extra**
- **mcp-nixos: drop mcp_1 override**
- **oterm: drop mcp_1 override**
- **powerview: drop mcp_1 override**
- **mcp-clickhouse: drop mcp_1 override**
- **pdf-mcp: use fastmcp_3**
- **hindsight-api-slim: use fastmcp_3**
- **robotframework-robocop: restore robocop-mcp**
- **python3Packages.fastmcp: use inherit for optional dependencies**

Assisted-by: OpenCode (mistral-5-flash)

---

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563493
base-commit: 337a06916109366a44a2f341df953e6f52208051
