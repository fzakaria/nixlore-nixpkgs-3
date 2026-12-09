From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.273.0 -> 3.283.0
Date: Wed, 09 Dec 2026 18:03:43 +0000
Message-ID: <592110.c7560921157@nixpkgs.nixlore.dev>
In-Reply-To: <592110@nixpkgs.nixlore.dev>
References: <592110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592110#issuecomment-7560921157
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209180343.b56uaRiiaT7sBdERkbU8By9frQGrcPtWx173nhykLJA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592110`
Commit: `4aef70f6bcd8144220624e63a3cc56c2c61f945f`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- pulumi

  ✅ 24 packages built:

- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-random
- python313Packages.pulumiverse-talos
- python313Packages.pulumi-linode
- python313Packages.pulumi-command
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-aws
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-azure-native
- python314Packages.pulumi
- python314Packages.pulumi-aws-native
- python314Packages.pulumi-random
- python314Packages.pulumiverse-talos
- python314Packages.pulumi-azure-native
- python314Packages.pulumi-hcloud
- python314Packages.pulumi-aws
- python314Packages.pulumi-linode
- python314Packages.pulumi-kubernetes
- python314Packages.pulumi-command

---

I got the following error:
```
error: hash mismatch in fixed-output derivation '/nix/store/s0hwf3jw3pyvkqsqk2b330mvw0ki7bv8-pulumi-3.279.0-go-modules.drv':
         specified: sha256-IPyDFSQNSAOa5YKUt/RVobWzIiMRIo2fcc905YO2QUU=
            got:    sha256-8DHMntnsI7LNJSQ45orN0BJdyCpj8evmrKrpWCCmPWw=
error: 1 dependencies of derivation '/nix/store/8sa73jcmiy2hdnzf3ji49qrk74f0if56-pulumi-3.279.0.drv' failed to build
```
