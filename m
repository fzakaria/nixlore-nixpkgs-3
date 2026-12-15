From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] k3s: update all packages
Date: Tue, 15 Dec 2026 21:07:29 +0000
Message-ID: <601924.r6360140793@nixpkgs.nixlore.dev>
In-Reply-To: <601924@nixpkgs.nixlore.dev>
References: <601924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601924#pullrequestreview-6360140793
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215210729.CkDkvWYM_VabWeqnLgQDqnOya6CNE5YA7YwJFokAQgU@z>

Approved.

Shouldn't the PR title be prefixed with `[Backport ...]`? CI doesn't seem to be complaining, but still...

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601924 --tests`
Commit: `5484047479d3649b21b7db5852e3220dbe631c4e`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- k3s_1_34
- k3s_1_34.tests.configuration
- k3s_1_34.tests.auto-deploy
- k3s_1_34.tests.image-upgrade
- k3s_1_34.tests.single-node
- k3s_1_34.tests.multi-node
- k3s_1_34.tests.etcd

  ✅ 18 tests built:

- k3s.tests.single-node (k3s_1_36.tests.single-node)
- k3s_1_35.tests.auto-deploy
- k3s.tests.etcd (k3s_1_36.tests.etcd)
- k3s.tests.auto-deploy (k3s_1_36.tests.auto-deploy)
- k3s_1_35.tests.single-node
- k3s.tests.image-upgrade (k3s_1_36.tests.image-upgrade)
- k3s.tests.multi-node (k3s_1_36.tests.multi-node)
- k3s.tests.configuration (k3s_1_36.tests.configuration)
- k3s_1_35.tests.configuration
- k3s_1_35.tests.multi-node
- k3s_1_35.tests.etcd
- k3s_1_37.tests.auto-deploy
- k3s_1_35.tests.image-upgrade
- k3s_1_37.tests.single-node
- k3s_1_37.tests.configuration
- k3s_1_37.tests.etcd
- k3s_1_37.tests.image-upgrade
- k3s_1_37.tests.multi-node

  ✅ 3 packages built:

- k3s (k3s_1_36)
- k3s_1_35
- k3s_1_37

Reviewed-by: maevii <maevii@users.noreply.github.com>
