From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rke2: update all packages
Date: Tue, 15 Dec 2026 21:12:55 +0000
Message-ID: <601916.r6360284473@nixpkgs.nixlore.dev>
In-Reply-To: <601916@nixpkgs.nixlore.dev>
References: <601916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601916#pullrequestreview-6360284473
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I got stuck dealing with the test failures but somehow just making the checks `wait_until_succeeds` didn't even occur to me... one nitpick, maybe the test change should be before the actual updates so tests build on all commits? Also `rancher -> nixos/tests/rancher` in the commit message

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601916 --tests`
Commit: `d0278c32eb4ba8e5e15e1898d412bcb01174f5ad`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- rke2_1_34

  ✅ 18 tests built:

- rke2.tests.single-node (rke2_1_36.tests.single-node, rke2_stable.tests.single-node)
- rke2_1_35.tests.etcd
- rke2.tests.etcd (rke2_1_36.tests.etcd, rke2_stable.tests.etcd)
- rke2.tests.auto-deploy (rke2_1_36.tests.auto-deploy, rke2_stable.tests.auto-deploy)
- rke2_1_35.tests.auto-deploy
- rke2.tests.configuration (rke2_1_36.tests.configuration, rke2_stable.tests.configuration)
- rke2.tests.image-upgrade (rke2_1_36.tests.image-upgrade, rke2_stable.tests.image-upgrade)
- rke2.tests.multi-node (rke2_1_36.tests.multi-node, rke2_stable.tests.multi-node)
- rke2_1_35.tests.configuration
- rke2_1_35.tests.single-node
- rke2_1_35.tests.image-upgrade
- rke2_1_37.tests.auto-deploy (rke2_latest.tests.auto-deploy)
- rke2_1_35.tests.multi-node
- rke2_1_37.tests.image-upgrade (rke2_latest.tests.image-upgrade)
- rke2_1_37.tests.single-node (rke2_latest.tests.single-node)
- rke2_1_37.tests.etcd (rke2_latest.tests.etcd)
- rke2_1_37.tests.configuration (rke2_latest.tests.configuration)
- rke2_1_37.tests.multi-node (rke2_latest.tests.multi-node)

  ✅ 3 packages built:

- rke2 (rke2_1_36, rke2_stable)
- rke2_1_35
- rke2_1_37 (rke2_latest)

Reviewed-by: maevii <maevii@users.noreply.github.com>
