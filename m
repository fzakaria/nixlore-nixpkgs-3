From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openur-ffmpeg: 9.0.2.508 -> 9.1.0.534
Date: Tue, 22 Dec 2026 00:02:30 +0000
Message-ID: <590896.c7931061984@nixpkgs.nixlore.dev>
In-Reply-To: <590896@nixpkgs.nixlore.dev>
References: <590896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590896#issuecomment-7931061984
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 590896 --tests`
Commit: [`1ebab2b8cdff77fd08472a4c0ab967faed355813`](https://github.com/NixOS/nixpkgs/commit/1ebab2b8cdff77fd08472a4c0ab967faed355813) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ebab2b8cdff77fd08472a4c0ab967faed355813..pull/590896/head))
Merge: [`8f44fe5eda1ac238e3cfe7cfeb51b46901027743`](https://github.com/NixOS/nixpkgs/commit/8f44fe5eda1ac238e3cfe7cfeb51b46901027743)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/50882713754/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 5 tests built:

- openur-ffmpeg.tests.pkg-config
- radarr.tests.radarr
- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- sonarr.tests.sonarr
- whisparr_3.tests.whisparr_3

  :white_check_mark: 5 packages built:

- openur-ffmpeg
- sonarr
- radarr
- whisparr (whisparr_2)
- whisparr_3

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- openur-ffmpeg.tests.pkg-config

  :white_check_mark: 5 packages built:

- openur-ffmpeg
- radarr
- sonarr
- whisparr (whisparr_2)
- whisparr_3

  :grey_question: 4 packages not supported on this runner:

- radarr.tests.radarr
- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- sonarr.tests.sonarr
- whisparr_3.tests.whisparr_3

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- radarr
- sonarr

  :white_check_mark: 1 test built:

- openur-ffmpeg.tests.pkg-config

  :white_check_mark: 3 packages built:

- openur-ffmpeg
- whisparr (whisparr_2)
- whisparr_3

  :grey_question: 4 packages not supported on this runner:

- radarr.tests.radarr
- sonarr.tests.sonarr
- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3
