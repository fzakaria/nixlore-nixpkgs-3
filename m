From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus/exporters/podman: add collector.diskUsage option
Date: Sun, 20 Dec 2026 16:57:29 +0000
Message-ID: <605118.c7890745329@nixpkgs.nixlore.dev>
In-Reply-To: <605118@nixpkgs.nixlore.dev>
References: <605118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605118#issuecomment-7890745329
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605118 --package nixosTests.prometheus-exporters.podman`
Commit: `cf364e3b7a0a59540d933175101c05db7943e19a`

---
### `x86_64-linux`

  ✅ 1 test built:

- nixosTests.prometheus-exporters.podman

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.prometheus-exporters.podman

---

The `aarch64-linux` test failure is unrelated and seems to be caused by the test harness not finding the `ln` command during test environment setup.
