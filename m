From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Nixos manual: error out on missing IDs
Date: Fri, 08 Feb 2019 09:58:12 +0000
Message-ID: <55436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55436
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

missing ids are generated randomly by docbook, and make the manual
non-reproducible.
This force-fails the build on such cases.

See #55375 and #55396

/cc @grahamc, @samueldr, @matthewbauer

- [X] Tested failure on missing IDs
- [X] Tested success when no IDs are missing
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55436
base-commit: 0fb3c51be3ca7a45d22a36a411b7d84d074bcbba
