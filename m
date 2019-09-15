From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alacritty reports strange error message on startup (unstable)
Date: Sun, 15 Sep 2019 17:11:07 +0000
Message-ID: <68854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68854
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Alacritty starts with this error message:
```
[2019-09-15 19:05] [WARN] Config window.start_maximized is deprecated; please use window.startup_mode instead
[2019-09-15 19:05] [WARN] Config render_timer is deprecated; please use debug.render_timer instead
[2019-09-15 19:05] [WARN] Config persistent_logging is deprecated; please use debug.persistent_logging instead
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.13, NixOS, 19.09pre192418.e19054ab3cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd, nixpkgs-20.03pre193019.a26445a2ddf"`
 - channels(earendil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: alacritty
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68854
