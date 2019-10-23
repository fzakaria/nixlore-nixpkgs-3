From: "asc11cat" <asc11cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No radius option in compton configuration.
Date: Wed, 23 Oct 2019 02:16:40 +0000
Message-ID: <71738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71738
X-GitHub-Login: asc11cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is not radius option in compton configuration.

**To Reproduce**
Steps to reproduce the behavior:
1. man configuration.nix
2. Search for compton
3. Try to find radius option.
4. ???

**Expected behavior**
Having a radius option.

*services.compton.shadowRadius*
or
*services.compton.radius*

**Additional context**
Manual page - https://github.com/chjj/compton/blob/master/man/compton.1.asciidoc
Needed option:
`-r, --shadow-radius=RADIUS`
*_The blur radius for shadows, in pixels. (defaults to 12)_*

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71738
