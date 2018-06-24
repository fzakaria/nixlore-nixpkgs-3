From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] kubernetes: 1.9.1 -> 1.9.8
Date: Sun, 24 Jun 2018 12:04:26 +0000
Message-ID: <42520.c399751619@nixpkgs.nixlore.dev>
In-Reply-To: <42520@nixpkgs.nixlore.dev>
References: <42520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42520#issuecomment-399751619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42520&attempt_id=7de9951a-264d-4ee6-9df8-959ed3b47970)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.kubernetes.dns, tests.kubernetes.rbac

Partial log (click to expand)
```
Cannot nix-instantiate `tests.kubernetes.dns' because:
error: attribute 'dns' in selection path 'tests.kubernetes.dns' not found

Cannot nix-instantiate `tests.kubernetes.rbac' because:
error: attribute 'rbac' in selection path 'tests.kubernetes.rbac' not found

```
