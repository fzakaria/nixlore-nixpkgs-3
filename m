From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] kubernetes: 1.9.1 -> 1.9.8
Date: Sun, 24 Jun 2018 12:02:59 +0000
Message-ID: <42520.c399751494@nixpkgs.nixlore.dev>
In-Reply-To: <42520@nixpkgs.nixlore.dev>
References: <42520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42520#issuecomment-399751494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42520&attempt_id=005be030-da17-4e80-bd1c-675bd6c0962b)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.kubernetes.dns.multinode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.singlenode, tests.kubernets.rbac.multinode

Partial log (click to expand)
```

Cannot nix-instantiate `tests.kubernetes.dns.singlenode' because:
error: attribute 'dns' in selection path 'tests.kubernetes.dns.singlenode' not found

Cannot nix-instantiate `tests.kubernetes.rbac.singlenode' because:
error: attribute 'rbac' in selection path 'tests.kubernetes.rbac.singlenode' not found

Cannot nix-instantiate `tests.kubernets.rbac.multinode' because:
error: attribute 'kubernets' in selection path 'tests.kubernets.rbac.multinode' not found

```
