From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8s: Don't lose rbac submodule with no explicit options
Date: Wed, 18 Jul 2018 10:00:51 +0000
Message-ID: <43728.c405879064@nixpkgs.nixlore.dev>
In-Reply-To: <43728@nixpkgs.nixlore.dev>
References: <43728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43728#issuecomment-405879064
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot 

```
❯ nix-build nixos/tests/kubernetes/rbac.nix nixos/tests/kubernetes/dns.nix
/nix/store/l0x0kkq8725ncbibxawnfq8d0hg7rs57-vm-test-run-kubernetes-rbac-multinode
/nix/store/x4g14iym30gk4y12v3gis1v447z85d4z-vm-test-run-kubernetes-rbac-singlenode
/nix/store/0c8qiiz3rcj6bp7jnd604kpr3iqdf0rz-vm-test-run-kubernetes-dns-multinode
/nix/store/27v45ihfv11zdlglk4zxpihqcr1fid3w-vm-test-run-kubernetes-dns-singlenode
```
