From: "rtacconi" <rtacconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] blood: init at 0.0.30
Date: Sat, 02 Jan 2027 12:54:33 +0000
Message-ID: <610538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610538
X-GitHub-Login: rtacconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102125433.9u7fze7yS0StgFaRtLlt_lDy9fRDqNFaZyebP9PaypM@z>

Add Blood programming language package

Homepage: https://blood-lang.org/
Based on: #606197, #606273
Reverted in: #606380

Assisted-by: Claude Code (claude-sonnet-5-6)

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610538
base-commit: a89b66bc0422401d627f3597a3b5a5f61a11d881
