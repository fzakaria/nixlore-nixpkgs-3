From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyter Notebook: no module named ipykernel_launcher
Date: Tue, 06 Mar 2018 09:27:01 +0000
Message-ID: <36370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36370
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
[I 10:16:12.608 NotebookApp] KernelRestarter: restarting kernel (1/5), new random ports
/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3.6m: No module named ipykernel_launcher

### Steps to reproduce
Installed Jupyter notebook, which starts normally. Executing Python code from inside the notebook however doesn't work.
Installed packages (from python36Packages):
- jupyter_core
- jupyter
- ipython
- ipykernel
- notebook

Issue both in stable and unstable channels.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-unstable-18.03pre130719.a66ce38acea, nixos-17.09.3129.1dcd022f01b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36370
