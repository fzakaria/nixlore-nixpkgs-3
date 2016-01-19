From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 17:18:08 +0000
Message-ID: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Step 1 of https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172913145.
I based this on [`environment.binsh`](https://github.com/NixOS/nixpkgs/blob/e67717bc8d545c593f974163a8a496f5f898b73d/nixos/modules/config/shells-environment.nix#L120-L134)
Bikesheds before we merge this:
- Is this a reasonable option name?
- Should it be `visible = false`? (I copied that from `binsh`)
- Should it carry a warning too, like `binsh`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12481
base-commit: 322a69137754aecf8ce9860b55d7c2bedcc7d873
