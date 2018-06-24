From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] kubernetes: 1.9.1 -> 1.9.8
Date: Sun, 24 Jun 2018 12:04:11 +0000
Message-ID: <42520.c399751595@nixpkgs.nixlore.dev>
In-Reply-To: <42520@nixpkgs.nixlore.dev>
References: <42520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42520#issuecomment-399751595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42520&attempt_id=5ee850f6-0d8e-4c58-93c4-026045726ef8)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.kubernetes.dns, tests.kubernetes.rbac

Partial log (click to expand)
```
Cannot nix-instantiate `tests.kubernetes.dns' because:
error: attribute 'dns' in selection path 'tests.kubernetes.dns' not found

Cannot nix-instantiate `tests.kubernetes.rbac' because:
error: attribute 'rbac' in selection path 'tests.kubernetes.rbac' not found

```
