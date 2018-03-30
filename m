From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: kubernetes fixes
Date: Fri, 30 Mar 2018 21:31:37 +0000
Message-ID: <37218.c377627981@nixpkgs.nixlore.dev>
In-Reply-To: <37218@nixpkgs.nixlore.dev>
References: <37218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37218#issuecomment-377627981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37218&attempt_id=a0c2b7dd-3247-4558-bf52-83494b108f00)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.kubernetes.dns.multinode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.rbac.singlenode

Partial log (click to expand)
```

Cannot nix-instantiate `tests.kubernetes.dns.singlenode' because:
[31;1merror:[0m undefined variable 'callSubTestsOnTheseSystems' at [1m/var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/nixos/release.nix[0m:299:26

Cannot nix-instantiate `tests.kubernetes.rbac.multinode' because:
[31;1merror:[0m undefined variable 'callSubTestsOnTheseSystems' at [1m/var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/nixos/release.nix[0m:302:27

Cannot nix-instantiate `tests.kubernetes.rbac.singlenode' because:
[31;1merror:[0m undefined variable 'callSubTestsOnTheseSystems' at [1m/var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/nixos/release.nix[0m:302:27

```
