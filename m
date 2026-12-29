From: "bea4dev" <bea4dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] shojiwm: init at 1.0.0
Date: Tue, 29 Dec 2026 15:07:44 +0000
Message-ID: <608963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608963
X-GitHub-Login: bea4dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229150744.jksaLu5Do_3onhIzVJYUay5HtOvoh_Yj3jneJvSWXXI@z>

ShojiWM is a Wayland compositor that is configured mainly in TypeScript or Rust, and also a library for building compositors in those languages.

As far as I have observed, more than 20 people use it daily on NixOS or Arch Linux. At the time of writing, it has 860 stars on GitHub.

At the moment, users have to add it to their flake inputs. I would like it to be in Nixpkgs to avoid this, which makes things easier for users and lowers the barrier to installing it. Since many people already use it, I intend to take responsibility and keep maintaining it.

Documentation: https://bea4dev.github.io/ShojiWM/

(Translated from Japanese by AI, Claude Opus 5.6.)

Original (Japanese)
ShojiWMは主にTypeScriptやRustで設定できるWaylandコンポジターであると同時に、それらの言語でコンポジターを作成できるライブラリでもあります。

私の観測した限りでは20人以上が日常的にNixOSもしくはArchLinuxで使用しています。この文章を執筆した時点でGitHubのスター数は860あります。

現状、flakeのinputに追記する必要があるので、これを避け、利用者側の負担を減らしてインストールの敷居を下げるためにnixpkgsへ追加してほしいです。既に多くの人に使用していただいている以上、責任をもってメンテナンスを続けるつもりです。

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608963
base-commit: b167fe89916110f80ddf972d28848dd83697b78e
