From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nodePackages.clean-css` is the wrong package
Date: Sat, 14 Mar 2020 03:47:23 +0000
Message-ID: <82527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82527
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
clean-css is the NodeJS library for clean-css. clean-css-cli is the package for the clean-css cli.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix run nixpkgs.nodePackages.clean-css`
2. cleancss ...

**Expected behavior**
The `cleancss` command should be available.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.8, NixOS, 20.03beta529.da92e0566d1 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(jlove): `""`
 - channels(root): `"nixos-20.03beta529.da92e0566d1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nodePackages.clean-css
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82527
