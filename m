From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] k3s: update all packages
Date: Mon, 28 Dec 2026 16:21:20 +0000
Message-ID: <608122.c8156683673@nixpkgs.nixlore.dev>
In-Reply-To: <608122@nixpkgs.nixlore.dev>
References: <608122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608122#issuecomment-8156683673
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608122 --additional-package nixosTests.k3s.all`
Commit: `0a629a49fc674a07c01554c705c237058e854898`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.image-upgrade-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_34

  ✅ 18 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_37
- nixosTests.k3s.all.auto-deploy-k3s_1_35
- nixosTests.k3s.all.auto-deploy-k3s_1_36
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_37
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_35
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_37
- nixosTests.k3s.all.image-upgrade-k3s_1_35
- nixosTests.k3s.all.image-upgrade-k3s_1_36
- nixosTests.k3s.all.image-upgrade-k3s_1_37
- nixosTests.k3s.all.single-node-k3s_1_35
- nixosTests.k3s.all.single-node-k3s_1_36
- nixosTests.k3s.all.single-node-k3s_1_37
- nixosTests.k3s.all.multi-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_36
- nixosTests.k3s.all.multi-node-k3s_1_37

  ✅ 3 packages built:

- k3s (k3s_1_36)
- k3s_1_37
- k3s_1_35
