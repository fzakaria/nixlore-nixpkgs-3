From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git does not show --branch-name in its help message
Date: Mon, 25 Nov 2019 18:39:48 +0000
Message-ID: <74182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74182
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nix-prefetch-git` does not show --branch-name in its help message

**To Reproduce**
Steps to reproduce the behavior:

```
nix run nixpkgs.nix-prefetch-git -c nix-prefetch-git --help
```

**Expected behavior**

I would expect to see a description of the `--branch-name` argument.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 19.09.1279.5f506b95f9f (Loris)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(cloud): `"home-manager, unstable-20.03pre197736.91d5b3f07d2"`
 - channels(root): `"nixos-19.09.1279.5f506b95f9f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74182
