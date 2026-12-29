From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: stop relying on /etc/NIXOS in switch-to-configuration and nixos-enter
Date: Tue, 29 Dec 2026 19:51:11 +0000
Message-ID: <608883.c8197896605@nixpkgs.nixlore.dev>
In-Reply-To: <608883@nixpkgs.nixlore.dev>
References: <608883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608883#issuecomment-8197896605
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229195111.KS1eQfRDL7SSfeIEoC-O76JLKWXPxi5KtxQqHDW-rjA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608883`
Commit: `6670ab87c42d538f2bee1a6961e8e325a7a4b9cc`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 8 packages built:

- disko
- nixos-install
- nixos-enter
- switch-to-configuration-ng
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
