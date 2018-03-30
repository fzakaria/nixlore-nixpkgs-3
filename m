From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: kubernetes fixes
Date: Fri, 30 Mar 2018 21:34:54 +0000
Message-ID: <37218.c377628593@nixpkgs.nixlore.dev>
In-Reply-To: <37218@nixpkgs.nixlore.dev>
References: <37218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37218#issuecomment-377628593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37218&attempt_id=67d3883f-0111-44a2-a391-1a0c42c291f2)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.kubernetes.dns.multinode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.rbac.singlenode

Partial log (click to expand)
```

Cannot nix-instantiate `tests.kubernetes.dns.singlenode' because:
[31;1merror:[0m attribute 'singlenode' in selection path 'tests.kubernetes.dns.singlenode' not found

Cannot nix-instantiate `tests.kubernetes.rbac.multinode' because:
[31;1merror:[0m attribute 'multinode' in selection path 'tests.kubernetes.rbac.multinode' not found

Cannot nix-instantiate `tests.kubernetes.rbac.singlenode' because:
[31;1merror:[0m attribute 'singlenode' in selection path 'tests.kubernetes.rbac.singlenode' not found

```
