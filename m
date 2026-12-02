From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-repo: 2.68.1 -> 2.75
Date: Wed, 02 Dec 2026 06:31:49 +0000
Message-ID: <596177.c7337116672@nixpkgs.nixlore.dev>
In-Reply-To: <596177@nixpkgs.nixlore.dev>
References: <596177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596177#issuecomment-7337116672
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202063149.Yf3i29E8EsrhldjM3T8WCO2YEFhk6MAHiALOcMVQ0bw@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 596177`
Commit: [`69d7e5891dab821bb08a3ac03b0c1016d028f85e`](https://github.com/NixOS/nixpkgs/commit/69d7e5891dab821bb08a3ac03b0c1016d028f85e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69d7e5891dab821bb08a3ac03b0c1016d028f85e..pull/596177/head))
Merge: [`936c92207e843098407a39331e86ce5f6ee4840f`](https://github.com/NixOS/nixpkgs/commit/936c92207e843098407a39331e86ce5f6ee4840f)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/46824621176/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
:white_check_mark: 1 package built:

- gitRepo (git-repo)

---
### `aarch64-linux`
:x: 3 packages failed to build:

- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
:white_check_mark: 1 package built:

- gitRepo (git-repo)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
:white_check_mark: 1 package built:

- gitRepo (git-repo)
