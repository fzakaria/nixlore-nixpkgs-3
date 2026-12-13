From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] k3s: update all packages
Date: Sun, 13 Dec 2026 18:25:17 +0000
Message-ID: <601924.c7677769122@nixpkgs.nixlore.dev>
In-Reply-To: <601924@nixpkgs.nixlore.dev>
References: <601924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601924#issuecomment-7677769122
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213182517.y85mAD4-Bs3Sz6BTXRiC3t4A2Bq5LB5swJR8KJ0dEX4@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601924 --additional-package nixosTests.k3s.all`
Commit: `5484047479d3649b21b7db5852e3220dbe631c4e`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.image-upgrade-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_34

  ✅ 18 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_35
- nixosTests.k3s.all.auto-deploy-k3s_1_37
- nixosTests.k3s.all.auto-deploy-k3s_1_36
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_37
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_35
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
