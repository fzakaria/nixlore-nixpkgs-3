From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aw-sync: init at 0.14.2
Date: Tue, 15 Dec 2026 15:25:14 +0000
Message-ID: <602812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602812
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215152514.Ouc2xXxo_Sl15yeWfArCV_APM7Ak1977XwvDkHBo_jE@z>

[aw-sync](https://github.com/ActivityWatch/aw-server-rust/tree/master/aw-sync) · [ActivityWatch v0.14.2](https://github.com/ActivityWatch/activitywatch/releases/tag/v0.14.2) · ActivityWatch/aw-server-rust#876

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] `nix-build -A aw-sync`
- [x] `cargo test` (222 passed, 0 failed)
- [x] `aw-sync --version` → `aw-sync 0.14.2`
- [x] `aw-sync sync --mode push --buckets test-a,test-b`
- [x] `aw-sync sync --mode pull`
- [x] `nixfmt --check`

```text
peers:    1 imported, 0 skipped, 0 failed
events:   2 pulled, 0 pushed (2 total)
```

Assisted-by: OpenAI Codex GPT-6.3-astra (commit, tests, PR)

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602812
base-commit: d419ffa705b1411aac44148a493feaee23bc72ff
