From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes test suites are broken following the dashboard rbac rename
Date: Wed, 18 Jul 2018 09:16:04 +0000
Message-ID: <43726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43726
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
@johanot 

Seems we missed this

### Steps to reproduce
```
❯ nix-build nixos/tests/kubernetes/rbac.nix
error: The option `services.kubernetes.addons.dashboard.rbac' is used but not defined.
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43726
