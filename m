From: "anton-rudeshko" <anton-rudeshko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yandex-disk: 0.1.6.1080 -> 0.1.6.1082
Date: Wed, 23 Dec 2026 19:59:52 +0000
Message-ID: <606598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606598
X-GitHub-Login: anton-rudeshko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223195952.McRC8tZgWJsNh8JKbbPO0fLeQ6fc437z5Vt7tTAtLNA@z>

After recent events yandex-disk service silently stopped working with `certificate verify failed` error in logs.

Version update fixes that, tested on local overlay (x86_64-linux).

Checked package builts, `--version` & `--help` on both archs, without enabling sync.

Unfortunately, no changelog is provided from the vendor.

Wayback URLs were dropped, because no suitable versions were found.

_Assisted-by: Codex (GPT-6)_

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] i686-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606598
base-commit: c0d74c66ba0d9b6056f8c2f7e27ecead921c47e0
