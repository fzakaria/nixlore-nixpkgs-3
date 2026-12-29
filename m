From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsd: replace with opengsd 1.24.3
Date: Tue, 29 Dec 2026 11:54:33 +0000
Message-ID: <581972.c8184609436@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972#issuecomment-8184609436
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229115433.X__Emx_cbmuRvgux6FzWxmaabps3zFd0TJjrzR4pKpc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581972 --checkout commit --package opengsd`
Commit: `6113f432f51db09f74ab9acc4f0f0f06a5301259`

---
### `x86_64-linux`

  ✅ 1 package built:

- opengsd

Package checks from this review result, tested on x86_64-linux only:
```console
$ /home/otavio/.cache/nixpkgs-review/pr-581972-4/results/opengsd-x86_64-linux/bin/gsd --version
1.24.2
$ /home/otavio/.cache/nixpkgs-review/pr-581972-4/results/opengsd-x86_64-linux/bin/gsd --help
GSD v1.24.2 — Git Ship Done
https://opengsd.net

Usage: gsd [options] [message...]
```
The help command printed all options and exited 0. The `gsd` alias evaluates to `opengsd`; no passthru tests are defined. Node.js is 26.15.1. `git diff --check` passed.

The checkout log and report both identify head `6113f432f51db09f74ab9acc4f0f0f06a5301259`. The 27.05 release notes now describe the replacement, alias, and relevant configuration changes.

Assisted-by: Codex (gpt-6.1-sol)
