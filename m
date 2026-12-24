From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] substitute: enable strictDeps, structuredAttrs, clean up
Date: Thu, 24 Dec 2026 12:23:22 +0000
Message-ID: <593818.c8032764049@nixpkgs.nixlore.dev>
In-Reply-To: <593818@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818#issuecomment-8032764049
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224122322.LX5rIvF7kogI9AgPDw-QnE0k6tLuwarnfdtO-slQJgY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593818`
Commit: `a7fc8174261eb6d243fe652e5ba017a863ef5527`

---
### `x86_64-linux`

  ⏩ 4 packages present in ofBorg's evaluation, but not found in the checkout:

- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.legacySingleArg

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 8 packages built:

- tests.substitute.multipleReplace
- tests.substitute.singleReplace
- tests.substitute.substitutions
- nixpkgs-manual
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references
```
error: Cannot build '/nix/store/zy5b2v4hykywx2l0pir364rdf9c5alqj-container-test-run-simple-container.drv'.
       Reason: missing system features
       Required features: {nixos-test, uid-range}
```
