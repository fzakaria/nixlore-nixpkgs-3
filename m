From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.6.0 -> 1.6.1
Date: Wed, 16 Dec 2026 10:50:36 +0000
Message-ID: <603140.c7768021187@nixpkgs.nixlore.dev>
In-Reply-To: <603140@nixpkgs.nixlore.dev>
References: <603140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603140#issuecomment-7768021187
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603140 --tests`
Commit: `d7a606d127816a20bf11c1dc04701d880c47ad27`

---
### `x86_64-linux`

  ✅ 3 tests built:

- udocker.tests.version
- apptainer.tests.image-hello-cowsay
- apptainer-overriden-nixos.tests.image-hello-cowsay

  ✅ 3 packages built:

- apptainer
- apptainer-overriden-nixos
- udocker

---
### `aarch64-linux`

  ✅ 3 tests built:

- udocker.tests.version
- apptainer-overriden-nixos.tests.image-hello-cowsay
- apptainer.tests.image-hello-cowsay

  ✅ 3 packages built:

- apptainer
- apptainer-overriden-nixos
- udocker
