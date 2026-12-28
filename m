From: "alingenhag" <alingenhag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hledger-fmt: fix man page installation
Date: Mon, 28 Dec 2026 08:31:09 +0000
Message-ID: <608388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608388
X-GitHub-Login: alingenhag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228083109.imA-pq5A3bfrIMK7FWRtEfPI_Z8l_Kpmm9G0ItBNbxY@z>

```
install: cannot stat 'target/x86_64-unknown-linux-gnu/assets/example.1': No such file or directory
```

Similar breakage: #607727 (lsd)

AI disclosure: Claude Code (Claude Opus 5.6) was used to diagnose the failure, write the change and test the build.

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

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608388
base-commit: 29278ef6c220dac951bc685f9b47b361cd932680
