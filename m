From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.11]: rke2: update all packages
Date: Mon, 28 Dec 2026 19:11:29 +0000
Message-ID: <608586.c8161332252@nixpkgs.nixlore.dev>
In-Reply-To: <608586@nixpkgs.nixlore.dev>
References: <608586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608586#issuecomment-8161332252
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608586 --additional-package nixosTests.rke2.all`
Commit: `652cd5e94925003a10c98e1068663dad09767ea1`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.image-upgrade-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_34
- rke2_1_34

  ✅ 18 tests built:

- nixosTests.rke2.all.auto-deploy-rke2_1_37
- nixosTests.rke2.all.auto-deploy-rke2_1_36
- nixosTests.rke2.all.auto-deploy-rke2_1_35
- nixosTests.rke2.all.configuration-rke2_1_35
- nixosTests.rke2.all.configuration-rke2_1_36
- nixosTests.rke2.all.configuration-rke2_1_37
- nixosTests.rke2.all.etcd-rke2_1_35
- nixosTests.rke2.all.etcd-rke2_1_36
- nixosTests.rke2.all.etcd-rke2_1_37
- nixosTests.rke2.all.image-upgrade-rke2_1_35
- nixosTests.rke2.all.image-upgrade-rke2_1_36
- nixosTests.rke2.all.image-upgrade-rke2_1_37
- nixosTests.rke2.all.single-node-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_36
- nixosTests.rke2.all.single-node-rke2_1_37
- nixosTests.rke2.all.multi-node-rke2_1_35
- nixosTests.rke2.all.multi-node-rke2_1_36
- nixosTests.rke2.all.multi-node-rke2_1_37

  ✅ 3 packages built:

- rke2 (rke2_1_36, rke2_stable)
- rke2_1_35
- rke2_1_37 (rke2_latest)
