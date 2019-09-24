From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zoom-us SSO open empty browser page
Date: Tue, 24 Sep 2019 11:39:37 +0000
Message-ID: <69352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69352
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
zoom-us package for Single Sign On opening empty web browser page browser tested Firefox and Chromium with the same result.

**To Reproduce**
1. Start zoom-us
2. Try to login with "Sign in with Google" or "Sign in with Facebook"

**Expected behavior**
Clicking the link for SSO should open the web page where user can be selected Ex. Google

**Additional context**
Tested in Archlinux with the same version of zoom and SSO work fine

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0, NixOS, 19.09beta317.88f32cca5a4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09beta317.88f32cca5a4, unstable-20.03pre193781.d484f2b7fc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69352
