From: "helinko" <helinko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zap fails to start
Date: Wed, 06 May 2020 14:28:01 +0000
Message-ID: <87106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87106
X-GitHub-Login: helinko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The package `zap` for ZAProxy seems to be broken. It's at least missing Java in the path, but even after installing `jre` or `jdk` separately it just starts up a grey screen with no errors to the console.

**To Reproduce**
Steps to reproduce the behavior:
1. Install zap
2. Run it simply as `zap`

**Notify maintainers**

@mogorman

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: zap
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87106
