From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.14.1 -> 1.14.2
Date: Tue, 04 Jun 2019 06:22:01 +0000
Message-ID: <62456.c498537708@nixpkgs.nixlore.dev>
In-Reply-To: <62456@nixpkgs.nixlore.dev>
References: <62456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62456#issuecomment-498537708
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Tests run clean locally.
```
nix-build ./nixos/release.nix -A tests.kubernetes.rbac.singlenode -A tests.kubernetes.rbac.multinode -A tests.kubernetes.dns.singlenode -A tests.kubernetes.dns.multinode
/nix/store/kgnciapazjrm3wgvp8mdffd4zxjxm894-vm-test-run-kubernetes-rbac-singlenode
/nix/store/4k8al94h8brr2rbq5hdg7b4zx8znmhh5-vm-test-run-kubernetes-rbac-multinode
/nix/store/vd8m653rq5am9i77x8wxx1vzs1vzwvln-vm-test-run-kubernetes-dns-singlenode
/nix/store/lyg791fz31vcvcn74b4lkirsr0xsv782-vm-test-run-kubernetes-dns-multinode
```
