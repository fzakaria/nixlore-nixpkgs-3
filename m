From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: kubernetes update package and module
Date: Tue, 27 Sep 2016 23:34:54 +0000
Message-ID: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This pull request is here to track progress on kubernetes package and nixos module update.**
## Status

It's mostly complete, but i need to test it end to end, with complete h/a cluster configuration.
## Tasks
### Packaging
- [x] update package
- [x] write nixos module
- [x] package flannel and write service
- [x] package calico and write service
- [ ] refactor, and improve
- [ ] run directly from nix store (mount needed store paths in pods)
### Testing
- [x] basic one-node test
- [ ] basic one-node test with flannel
- [ ] basic one-node test with flannel+calico
- [ ] h/a cluster test with deterministic routing
- [ ] h/a cluster test with flannel
- [ ] h/a cluster test with flannel+calico
## What's next

I will release nix-kubernetes-aws tool that generates cloudformation configs for kubernetes on aws, similar as kube-aws from coreos, but more awesome and more deterministic ;)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19023
base-commit: f590c6e464d50ddb116e6debc5aab02747324b3b
