From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add `uid-range` to the default system features
Date: Thu, 31 Dec 2026 21:08:18 +0000
Message-ID: <609952.c8265472866@nixpkgs.nixlore.dev>
In-Reply-To: <609952@nixpkgs.nixlore.dev>
References: <609952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609952#issuecomment-8265472866
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609952 --additional-package nixosTests.nix-config --additional-package nixosTests.nix-daemon-unprivileged --additional-package nixosTests.hydra --additional-package nixosTests.nix-required-mounts`
Commit: `d38ec1c39fe967f7b8c311437f7ec741ffda0ddf`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 4 tests built:

- nixosTests.nix-daemon-unprivileged
- nixosTests.nix-config
- nixosTests.hydra
- nixosTests.nix-required-mounts

  ✅ 4 packages built:

- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
