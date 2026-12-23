From: "AnkurAlpha" <AnkurAlpha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.fimloom-nvim: init at 0.2.1-unstable-2026-12-22
Date: Wed, 23 Dec 2026 19:42:54 +0000
Message-ID: <606594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606594
X-GitHub-Login: AnkurAlpha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223194254.i7CrNY2C-kzodl8TrvuZGjItPf8qVo1iRLdbApTZMK0@z>

FIMLoom is a local fill-in-the-middle code completion plugin for Neovim.(i.e. a local code completion plugin), which is plugin specially made for running locally using local LLM models, with the help of llama.cpp and ollama. I personally liked the idea of having smaller tasks which doesnt need to big llms, should be done through smaller llms which can run on our own hardware, and that's the reason why I created it, and why I want to make it available as a Nixpkgs package.

The AI assistance is being used for boiler plates, summarizing code, packaging and debugging assistance, rest the testing, verification, fixes are done manually. I was using ChatGPT 6 Luna for Nix packageing, runtime dependency configuration, debugging and boilerplates. I have mostly worked on running build and doing headless smoke test on my personal hardware which is x86_64-linux and manually check if the plugin working as expected or not. The final results and test cases were done and reviewed by me.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606594
base-commit: b5fedc4b66b6712a5899854cf83a3e4dde5b6202
