From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim fails to build in latest nixos-unstable
Date: Fri, 21 Feb 2020 21:40:09 +0000
Message-ID: <80750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80750
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`neovim` is failing to build in latest nixos-unstable due to a lua-rocks dependency

**To Reproduce**
Steps to reproduce the behavior:
1.Install neovim in the nixos-unstable channel

**Expected behavior**
Builds properly

**Additional context**
Build log is here https://gist.github.com/mdedetrich/83badb15f5ca142e16ccdb560d34e602

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.0, NixOS, 20.03pre211190.a21c2fa3ea2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.09pre213994.e2b4abe3c8f, nixpkgs-unstable-20.09pre214209.f098b0dd2cd"`
 - channels(mdedetrich): `"nixpkgs-20.09pre214168.686274ea62c"`
 - nixpkgs: `/home/mdedetrich/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: neovim
# a list of nixos modules affected by the problem
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80750
