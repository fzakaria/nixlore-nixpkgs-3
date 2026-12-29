From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: support older Python versions
Date: Tue, 29 Dec 2026 07:21:30 +0000
Message-ID: <608698.c8177917910@nixpkgs.nixlore.dev>
In-Reply-To: <608698@nixpkgs.nixlore.dev>
References: <608698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608698#issuecomment-8177917910
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608698`
Commit: [`7f94ba146baf45280a088ad67208c545bd6f761d`](https://github.com/NixOS/nixpkgs/commit/7f94ba146baf45280a088ad67208c545bd6f761d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f94ba146baf45280a088ad67208c545bd6f761d..pull/608698/head))
Merge: [`0af7fa9a2f484a489a69d63faac6c7a50d9dc7a1`](https://github.com/NixOS/nixpkgs/commit/0af7fa9a2f484a489a69d63faac6c7a50d9dc7a1)

Triggered by @UlyssesZh (26196187)
Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/52430792629/attempts/3

---
### `x86_64-linux`
:x: 14 packages failed to build:

- ao3downloader
- brutalmaze
- coq-kernel
- katawa-shoujo-re-engineered
- kohighlights
- netexec
- odoo17
- odoo18
- odoo19
- patray
- renpy
- renpyMinimal
- sl1-to-photon
- reno
:white_check_mark: 1 package built:

- apostrophe

---
### `aarch64-linux`
:x: 14 packages failed to build:

- ao3downloader
- brutalmaze
- coq-kernel
- kohighlights
- katawa-shoujo-re-engineered
- odoo17
- netexec
- odoo18
- patray
- odoo19
- renpy
- renpyMinimal
- sl1-to-photon
- reno
:white_check_mark: 1 package built:

- apostrophe

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- ao3downloader
- coq-kernel
- katawa-shoujo-re-engineered
- renpy
- renpyMinimal
:white_check_mark: 1 package built:

- reno
