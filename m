From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fish does not tab complete man pages
Date: Tue, 31 Dec 2019 15:40:11 +0000
Message-ID: <76745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76745
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tab completion for man pages does not work in the fish shell.

**To Reproduce**
Steps to reproduce the behavior:
1. Enter a fish shell
2. Type "man " followed by the first few letters of an installed package command
3. Press tab

**Expected behavior**
Fish should complete the man page command.

**Additional context**
This appears related to #14472.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.14, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(jlove): `""`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: fish, man-db
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76745
