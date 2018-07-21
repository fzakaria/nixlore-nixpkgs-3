From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes 1.10 -> 1.11
Date: Sat, 21 Jul 2018 10:29:16 +0000
Message-ID: <43882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43882
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The kubernetes package should be upgraded from 1.10 to 1.11.

With this upgrade will also follow some refactorings of the nixos kubernetes module, because of the many kubenetes API-changes. See: https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG-1.11.md

Changes to module nixos/kubernetes could include:

- Implement use of kubelet auto TLS-bootstrapping: https://kubernetes.io/docs/reference/command-line-tools-reference/kubelet-tls-bootstrapping/, https://kubernetes.io/docs/reference/command-line-tools-reference/kubelet-tls-bootstrapping/

- Removal of access to insecure ports in the cluster

- Replace KubeDNS with CoreDNS

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43882
