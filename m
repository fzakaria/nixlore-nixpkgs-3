From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: rename humancalico to akshatagarwl
Date: Tue, 15 Dec 2026 21:08:57 +0000
Message-ID: <602956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602956
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renames my maintainer handle from `humancalico` to my GitHub username, `akshatagarwl` (same `githubId`, 51334444), and updates my email. All six packages that listed `humancalico` now list `akshatagarwl`:

| Package | Maintainers after |
|---|---|
| cargo-criterion | akshatagarwl, matthiasbeyer |
| cilium-cli | akshatagarwl, qjoly, ryan4yin, maxskokov |
| dotenv-linter | akshatagarwl |
| hubble | akshatagarwl, FKouhai |
| libnbd | akshatagarwl |
| libspng | akshatagarwl |

`rg humancalico` over the tree finds nothing else, and `lib.maintainers.humancalico` no longer exists. No package outputs change.

## Things done

- [x] Evaluated `meta.maintainers` for all six packages on this commit.
- [x] `nixfmt --check maintainers/maintainer-list.nix` passes.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602956
base-commit: 131c132909a22ce88b76437a8dc46ca4ff2de87f
