From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes broken
Date: Fri, 23 Feb 2018 15:59:23 +0000
Message-ID: <35403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35403
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
#35330 broke building Kubernetes.

```
Detected go version: go version go1.10 linux/amd64.
Kubernetes requires go1.9.1 or greater.
Please install go1.9.1 or later.
```

`all-packages.nix` probably just needs a `go = go_1_9;`.

Edit: Please do make sure the K8s tests work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35403
